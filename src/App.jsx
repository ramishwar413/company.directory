const fetchCompanies = async () => {
  try {
    setLoading(true);
    setError(null);

    const { data, error: fetchError } = await supabase
      .from('companies')
      .select('*')
      .order('name');

    if (fetchError) {
      console.error(
        "Error fetching companies:",
        fetchError.message,
        fetchError.details,
        fetchError.hint,
        fetchError.code
      );
      alert(`Error fetching companies: ${fetchError.message || "Unknown error"}`);
      throw fetchError;
    }

    const companiesData = data || [];
    setCompanies(companiesData);

    const uniqueIndustries = [...new Set(companiesData.map((c) => c.industry || ''))]
      .filter(Boolean)
      .sort();
    const uniqueLocations = [...new Set(companiesData.map((c) => c.location || ''))]
      .filter(Boolean)
      .sort();

    setIndustries(uniqueIndustries);
    setLocations(uniqueLocations);
  } catch (err) {
    setError(err instanceof Error ? err.message : String(err));
    console.error("Error fetching companies:", err.message || err);
  } finally {
    setLoading(false);
  }
};

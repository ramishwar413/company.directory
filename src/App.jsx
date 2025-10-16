import { useEffect, useState } from 'react';
import { Building2, Loader2, AlertCircle } from 'lucide-react';
import { supabase } from './lib/supabase';
import { CompanyCard } from './components/CompanyCard';
import { FilterControls } from './components/FilterControls';
import { Pagination } from './components/Pagination';

const RESULTS_PER_PAGE = 12;

function App() {
  const [companies, setCompanies] = useState([]);
  const [filteredCompanies, setFilteredCompanies] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [currentPage, setCurrentPage] = useState(1);
  const [filters, setFilters] = useState({
    search: '',
    industry: '',
    location: '',
  });
  const [sortField, setSortField] = useState('name');
  const [sortOrder, setSortOrder] = useState('asc');
  const [industries, setIndustries] = useState([]);
  const [locations, setLocations] = useState([]);

  useEffect(() => {
    fetchCompanies();
  }, []);

  useEffect(() => {
    filterAndSortCompanies();
  }, [companies, filters, sortField, sortOrder]);

  useEffect(() => {
    setCurrentPage(1);
  }, [filters]);

  const fetchCompanies = async () => {
    try {
      setLoading(true);
      setError(null);

      const { data, error: fetchError } = await supabase
        .from('companies')
        .select('*')
        .order('name');

      if (fetchError) throw fetchError;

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
    } catch (j) {
      setError(j instanceof Error ? j.message : String(j));
      console.error("Error fetching companies:", j.message, j.details, j.hint, j.code);
      alert(`Error fetching companies: ${j.message || "Unknown error"}`);
    } finally {
      setLoading(false);
    }
  };

  const filterAndSortCompanies = () => {
    let result = Array.isArray(companies) ? [...companies] : [];

    if (filters.search) {
      const searchLower = filters.search.toLowerCase();
      result = result.filter((company) => {
        const name = (company.name || '').toString().toLowerCase();
        const description = (company.description || '').toString().toLowerCase();
        const industry = (company.industry || '').toString().toLowerCase();
        const location = (company.location || '').toString().toLowerCase();
        return (
          name.includes(searchLower) ||
          description.includes(searchLower) ||
          industry.includes(searchLower) ||
          location.includes(searchLower)
        );
      });
    }

    if (filters.industry) {
      result = result.filter((company) => (company.industry || '') === filters.industry);
    }

    if (filters.location) {
      result = result.filter((company) => (company.location || '') === filters.location);
    }

    result.sort((a, b) => {
      if (sortField === 'name') {
        const aName = (a.name || '').toString().toLowerCase();
        const bName = (b.name || '').toString().toLowerCase();
        const cmp = aName.localeCompare(bName);
        return sortOrder === 'asc' ? cmp : -cmp;
      }

      if (sortField === 'employee_count') {
        const aVal = Number(a.employee_count || 0);
        const bVal = Number(b.employee_count || 0);
        if (aVal < bVal) return sortOrder === 'asc' ? -1 : 1;
        if (aVal > bVal) return sortOrder === 'asc' ? 1 : -1;
        return 0;
      }

      if (sortField === 'founded_year') {
        const aVal = Number(a.founded_year || 0);
        const bVal = Number(b.founded_year || 0);
        if (aVal < bVal) return sortOrder === 'asc' ? -1 : 1;
        if (aVal > bVal) return sortOrder === 'asc' ? 1 : -1;
        return 0;
      }

      return 0;
    });

    setFilteredCompanies(result);
  };

  const handleSortChange = (field, order) => {
    setSortField(field);
    setSortOrder(order);
  };

  const totalPages = Math.max(1, Math.ceil(filteredCompanies.length / RESULTS_PER_PAGE));
  const paginatedCompanies = filteredCompanies.slice(
    (currentPage - 1) * RESULTS_PER_PAGE,
    currentPage * RESULTS_PER_PAGE
  );

  if (loading) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-gray-50 to-gray-100 flex items-center justify-center">
        <div className="flex items-center gap-3 text-gray-600">
          <Loader2 className="w-6 h-6 animate-spin" />
          <span className="text-lg">Loading companies...</span>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="min-h-screen bg-gradient-to-br from-gray-50 to-gray-100 flex items-center justify-center p-4">
        <div className="bg-white rounded-xl shadow-lg p-8 max-w-md w-full">
          <div className="flex items-center gap-3 text-red-600 mb-4">
            <AlertCircle className="w-8 h-8" />
            <h2 className="text-xl font-semibold">Error Loading Data</h2>
          </div>
          <p className="text-gray-600 mb-6">{error}</p>
          <button
            onClick={fetchCompanies}
            className="w-full px-4 py-2.5 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition"
          >
            Try Again
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-gray-50 to-gray-100">
      <div className="max-w-7xl mx-auto px-4 py-8 sm:px-6 lg:px-8">
        <header className="mb-8">
          <div className="flex items-center gap-3 mb-2">
            <div className="w-12 h-12 bg-gradient-to-br from-blue-600 to-blue-700 rounded-xl flex items-center justify-center">
              <Building2 className="w-7 h-7 text-white" />
            </div>
            <div>
              <h1 className="text-3xl font-bold text-gray-900">Company Directory</h1>
              <p className="text-gray-600 mt-1">Discover and explore innovative companies</p>
            </div>
          </div>
        </header>

        <FilterControls
          filters={filters}
          onFiltersChange={(next) => setFilters((prev) => ({ ...prev, ...next }))}
          industries={industries}
          locations={locations}
          sortField={sortField}
          sortOrder={sortOrder}
          onSortChange={handleSortChange}
        />

        {filteredCompanies.length === 0 ? (
          <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
            <Building2 className="w-16 h-16 text-gray-300 mx-auto mb-4" />
            <h3 className="text-xl font-semibold text-gray-900 mb-2">No companies found</h3>
            <p className="text-gray-600">Try adjusting your filters to see more results</p>
          </div>
        ) : (
          <>
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              {paginatedCompanies.map((company) => (
                <CompanyCard key={company.id} company={company} />
              ))}
            </div>

            {totalPages > 1 && (
              <div className="mt-8">
                <Pagination
                  currentPage={currentPage}
                  totalPages={totalPages}
                  onPageChange={(page) => setCurrentPage(page)}
                  totalResults={filteredCompanies.length}
                  resultsPerPage={RESULTS_PER_PAGE}
                />
              </div>
            )}
          </>
        )}
      </div>
    </div>
  );
}

export default App; // ✅ IMPORTANT: this fixes the error

import { Building2, MapPin, Users, Calendar, ExternalLink } from 'lucide-react';

export function CompanyCard({ company }) {
  return (
    <div className="bg-white rounded-xl shadow-sm border border-gray-200 hover:shadow-md transition-shadow duration-200">
      <div className="p-6">
        {/* Header */}
        <div className="flex items-start justify-between mb-4">
          <div className="flex items-center gap-3">
            <div className="w-12 h-12 bg-gradient-to-br from-blue-500 to-blue-600 rounded-lg flex items-center justify-center text-white font-semibold text-lg">
              {company.name?.charAt(0) || 'C'}
            </div>
            <div>
              <h3 className="text-lg font-semibold text-gray-900">{company.name}</h3>
              <span className="inline-flex items-center gap-1 text-sm text-blue-600 font-medium">
                <Building2 className="w-3.5 h-3.5" />
                {company.industry}
              </span>
            </div>
          </div>

          {company.website && (
            <a
              href={company.website}
              target="_blank"
              rel="noopener noreferrer"
              className="text-gray-400 hover:text-blue-600 transition-colors"
              aria-label="Visit website"
            >
              <ExternalLink className="w-5 h-5" />
            </a>
          )}
        </div>

        {/* Description */}
        {company.description && (
          <p className="text-gray-600 text-sm mb-4 line-clamp-2">
            {company.description}
          </p>
        )}

        {/* Company Info */}
        <div className="flex flex-wrap gap-4 text-sm text-gray-600">
          {/* Location */}
          {company.location && (
            <div className="flex items-center gap-1.5">
              <MapPin className="w-4 h-4 text-gray-400" />
              <span>{company.location}</span>
            </div>
          )}

          {/* Employee Count */}
          {company.employee_count > 0 && (
            <div className="flex items-center gap-1.5">
              <Users className="w-4 h-4 text-gray-400" />
              <span>{company.employee_count.toLocaleString()} employees</span>
            </div>
          )}

          {/* Founded Year */}
          {company.founded_year && (
            <div className="flex items-center gap-1.5">
              <Calendar className="w-4 h-4 text-gray-400" />
              <span>Founded {company.founded_year}</span>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

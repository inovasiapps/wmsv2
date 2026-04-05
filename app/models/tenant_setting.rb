# frozen_string_literal: true

require "json"

class TenantSetting < ApplicationRecord
  belongs_to :tenant, optional: true

  validates :tenant, uniqueness: true, allow_nil: true
  validates :company_name, length: { maximum: 255 }, allow_blank: true
  validates :company_phone, length: { maximum: 255 }, allow_blank: true
  validates :company_email,
            format: { with: URI::MailTo::EMAIL_REGEXP },
            allow_blank: true
  validates :company_website,
            format: { with: /\Ahttps?:\/\/.+\z/i, message: "must start with http:// or https://" },
            allow_blank: true
  validates :company_tax_id, length: { maximum: 255 }, allow_blank: true

  before_validation :normalize_company_fields

  def self.for_tenant(tenant_obj)
    find_or_create_by!(tenant: tenant_obj)
  end

  def self.company_profile
    for_tenant(Tenant.default_company!)
  end

  def initialize_defaults
    self.company_name ||= tenant&.name
    self.numbering_json ||= default_numbering_formats
  end

  def numbering_format_for(document_type)
    normalized_numbering_formats[document_type.to_s]
  end

  def numbering_formats
    normalized_numbering_formats
  end

  def set_numbering_format(document_type, format)
    formats = normalized_numbering_formats
    formats[document_type.to_s] = format
    update!(numbering_json: formats)
  end

  def display_company_name
    company_name.presence || tenant&.name
  end

  private

  def normalize_company_fields
    self.company_name = company_name.to_s.strip.presence
    self.company_phone = company_phone.to_s.strip.presence
    self.company_email = company_email.to_s.strip.downcase.presence
    self.company_tax_id = company_tax_id.to_s.strip.presence
    self.company_website = normalize_website(company_website)
  end

  def normalize_website(value)
    cleaned = value.to_s.strip
    return nil if cleaned.blank?
    return cleaned if cleaned.match?(/\Ahttps?:\/\//i)

    "https://#{cleaned}"
  end

  def default_numbering_formats
    {
      "maintenance_request" => "MRQ-%Y%m-%04d",
      "pm_schedule" => "PMS-%Y%m-%04d",
      "work_order" => "WO-%Y%m-%04d",
      "inspection_log" => "INS-%Y%m-%04d",
      "stock_movement" => "SM-%Y%m-%04d",
      "asset" => "AST-%04d",
      "sparepart" => "SP-%04d"
    }
  end

  def normalized_numbering_formats
    value = numbering_json
    case value
    when Hash
      value
    when String
      JSON.parse(value)
    else
      default_numbering_formats
    end
  rescue JSON::ParserError
    default_numbering_formats
  end
end

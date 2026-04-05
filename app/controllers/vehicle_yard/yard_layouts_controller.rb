# frozen_string_literal: true

class VehicleYard::YardLayoutsController < ModuleBaseController
  def show
    authorize_module!("yard_layout", action_name)

    @page_title = "Yard Layout"
    @yard_areas = YardArea.includes(yard_zones: :yard_slots).order(:name)
    @layout_cards = @yard_areas.map do |area|
      zones = area.yard_zones
      slots = zones.flat_map(&:yard_slots)
      {
        area: area,
        zone_count: zones.size,
        slot_count: slots.size,
        occupied_count: slots.count { |slot| slot.occupancy_status == "occupied" },
        reserved_count: slots.count { |slot| slot.occupancy_status == "reserved" },
        empty_count: slots.count { |slot| slot.occupancy_status == "empty" }
      }
    end
  end
end

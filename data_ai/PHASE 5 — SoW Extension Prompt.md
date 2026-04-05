Generate the customer SoW-specific business process extension layer on top of the core WMS KD and core Vehicle & Yard system.

The system must support these SoW-specific flows:
- import KD packing list periodically
- packing list no., case mark no., part number, parent-child structure
- unloading from external warehouse
- inbound to external warehouse transit area
- outbound from external warehouse
- unloading to internal warehouse
- inbound to internal warehouse transit area
- inbound to Chery warehouse
- inbound to Handal warehouse
- move to unpacking area
- scan case mark + part number + input quantity
- record cripple product

Vehicle SoW-specific flows:
- import vehicle data from production/hyvision
- VIN verification
- RFID tag installation and registration
- inbound to temporary yard
- transfer to warehouse or other yard
- yard allocation by model / type / variant
- aging control and maintenance recording

Outbound SoW-specific flows:
- DMS-driven sales order VIN data
- outbound type: sales order, media/event, manual outbound
- VIN picking
- dealer selection
- car carrier selection
- outbound status and outbound date
- washing status update
- PDI status update
- actual outbound via scan
- BASTK printing by batch
- outbound history per VIN

Additional SoW-specific layers:
- supplier delivery tracking
- invoice submission
- OEM/subsidiary invoicing status
- FSSC number
- automatic status logs

Design these as business process extensions, not replacements for core modules.
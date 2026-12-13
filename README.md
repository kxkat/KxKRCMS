# kxkrcms

AI Policy: Code is NOT written by AI. I may use AI to generate comments. If I
use AI, I am using a self hosted model that I am running on my machine, not in a
datacenter.

## KxKat's Radio Channel Management System

A zone based system for organizing ham radio channels.

This system provides a way to manage and organize radio channels. You are then
able to export the channels in a CSV file compatable with your radio system, IE
Chirp, of Digital CPS. The CSV files can then be imported into the radios
programming software and uploaded to the radio.

### Supported Radios

- [ ] Analog Chirp compatable radios
- [ ] Digital radios
    - [ ] Anytone
        - [ ] AT 890

### Structure

The app contains a master list of all channels. Zones can be created and
channels can be added to zones. Zones can then be added to radios. A radio can
be exported to CSV files. Radios are based off radio templates. A template is
equivalent to a specific model radio, containing info about the capabilities.
The actual radio has a template with its capabilities for then also contains its
zones/channels. This allows for a template "Baofeng UV5R" to be used for both
"Search and Rescue HT" radios as well as "Civil Air Patrol HT" radios.

## Developer Notes

This will be a web app. Data should be stored in the IndexedDB database. I need
to find out how to handle this.

Timeline... ish
- [ ] Add analog chirp compatable
- [ ] add analog option for AT 890




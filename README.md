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

#### Persistant - Global

The whole config can be exported and backed up. The data will be stored as JSON.
I am planning to add encryption support in the future for security reasons. The
data will be stored as:
```json
{
    "version": 2026010200, // YYYYMMDDXX
    "channels": [
        // CHANNEL LIST GOES HERE - SEE BELOW
    ],
    "zones": [
        // ZONE LIST GOES HERE - SEE BELOW
    ]
}
```

#### Classes

##### Channel

A channel contains all channel specific things. Channels use the `name` field as
the unique identifier.

###### Persistant

```json
[
    {
        "name": "Channel 1",
        "rxFreq": "146.52000",
        "txFreq": "146.52000",
        "mode": "nfm",
        "rxSqlSig": { "type": "ctcss", "value": "218.1" },
        "txSqlSig": { "type": "ctcss", "value": "218.1" },
        "power": "50.0",
        "txEnable": true,
        "comment": "2m Calling + CTCSS code",
        "extensions": [/* Extensions go here */]
    }
    // MORE CHANNELS
]
```

##### Zone

A list of channels up to the global zone size limit (24 +1 for zone ID channel).
Each zone will be a `List<Channel>`. Zones use their name as the unique
identifier.

###### Persistant

Zones will be stored persistant as json. Each zone will have a name and a list
of channels. The list of channels will be a list of channel indexes for channels
in the global channel list.
```json
[
    {
        "name": "ZONE_NAME",
        "channels": [
            1,
            25,
            2,
            6,
            // etc...
        ]
    }
    // MORE ZONES
]
```

## Developer Notes

This will be a web app. Data should be stored in the IndexedDB database. I need
to find out how to handle this.

Timeline... ish
- [ ] Add analog chirp compatable
- [ ] add analog option for AT 890




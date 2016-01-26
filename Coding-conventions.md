# Coding conventions

## General guidelines

Be explicit, it is better to call something long like sim_card_mb_size or simCardMBSize than size.

## Javascript guidelines

Braces go this way

    if ( chicken_rice == true ) {
        // love chicken rice
    }

## Naming conventions

### Durations
All duration type variables are named this way XXX_duration XXXDuration, not period, not length etc. 

For example:

1. The duration of how long a tourist is traveling would be called travel_duration or travelDuration. 
2. The duration of how long moving cargo between 2 cargo depots would be transport_duration or transportDuration. 
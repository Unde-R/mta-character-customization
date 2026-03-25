# Character Customization Script

A comprehensive character customization system for Multi Theft Auto (MTA). This resource allows players to customize their character's appearance, including skin selection and clothing items, with a modern GUI interface.

## Features

✨ **Skin Selection**
- Multiple male and female skin options
- Left/right arrow navigation for easy browsing
- Real-time character preview updates

👕 **Clothing Customization**
- Multiple clothing categories: Face, Shirt, Pants, Shoes, and Gloves
- Individual controls for each clothing type
- Visual feedback showing current selection (e.g., "Shirt (2/5)")
- Dynamic texture application using DX shaders

🔄 **Character Rotation**
- Rotate left/right buttons for better character preview
- Full 360-degree rotation capability

💾 **Persistence**
- Save customization to database
- Auto-load saved customization on character selection
- Restore to previous appearance if customization is cancelled

🎨 **Modern UI**
- DGS (DX GUI System) interface
- Smooth hover effects on buttons
- Click sound effects
- Responsive window layout

## Requirements

### Server Requirements
- Multi Theft Auto Server
- MySQL database module (`mysql` export)
- Global resource (for money handling) - `exports.global:hasMoney()` and `exports.global:takeMoney()`

### Client Requirements
- DGS Resource (DX GUI System)
- Latest MTA client

### Security & Permissions
Players require $2,500 to use the customization service.

## Installation

1. **Download the resource** to your server's resources folder:
   ```
   customization/
   ```

2. **Ensure dependencies are running** in your server configuration:
   - `mysql` resource
   - `global` resource
   - `dgs` resource

3. **Add to server configuration** (`mtaserver.conf`):
   ```xml
   <resource src="customization" startup="1" protected="0" />
   ```

4. **Ensure the database table exists** with columns:
   - `id` (player character ID)
   - `skin` (integer)
   - `clothes` (JSON formatted string)

5. **Restart or start the resource**:
   ```
   start customization
   ```

## File Structure

```
customization/
├── server.lua           # Server-side logic for saving/loading customization
├── client.lua           # Client-side GUI and character customization
├── g_clothes.lua        # Clothing table definitions for all skins
├── meta.xml             # Resource manifest
├── img/
│   ├── arrow.png        # Left navigation arrow
│   └── arrow2.png        # Right navigation arrow
├── sounds/
│   └── sound3.mp3       # Click sound effect
└── textures/
    ├── 1/               # Skin 1 clothing textures
    ├── 7/               # Skin 7 clothing textures
    ├── 12/              # Skin 12 clothing textures
    ├── 18/              # Skin 18 clothing textures
    ├── 19/              # Skin 19 clothing textures
    ├── 21/              # Skin 21 clothing textures
    ├── 29/              # Skin 29 clothing textures
    ├── 93/              # Skin 93 clothing textures
    └── ...              # Additional skin texture folders
```

## Usage

### For Players

1. **Approach the customization ped** (NPC shop) and left-click on them
2. **If you have $2,500**:
   - The customization interface will open
   - Use left/right arrows to browse different skins
   - Use clothing controls to customize each clothing item
   - Use "Rotate Left/Right" buttons to preview your character
   - Click "Save Customization" to confirm (costs $2,500)
   - Click "Cancel" to discard changes

3. **On character selection**:
   - Previously saved customization will automatically apply

### Server Events

**Server-side Events:**
- `customization:saveCustomization` - Triggered when player saves customization
- `customization:restorePlayerClothes` - Triggered when player cancels customization
- `account:character:select` - Clears shader data on character switch

**Client-side Events:**
- `setPlayerClothe` - Apply clothes to a player
- `setPlayersClothes` - Apply clothes to all players
- `clearPlayerShaderClothe` - Remove character shaders

## Configuration

### Modifying Customization Cost

Edit the amount in `client.lua` (line ~21):
```lua
if exports.global:hasMoney(localPlayer, 2500) then  -- Change 2500 to desired amount
```

And in `server.lua` (line ~21):
```lua
exports.global:takeMoney(element, 2500)  -- Change 2500 to match client amount
```

### Adding New Skins

1. **Add clothing definitions** to `g_clothes.lua`:
   ```lua
   [99] = {  -- Skin model ID
       ["Face"] = { [1] = "face01.png", [2] = "face02.png" },
       ["Shirt"] = { [1] = "shirt01.png" },
       ["Pants"] = { [1] = "pants01.png" },
       ["Shoes"] = {},
       ["Gloves"] = {}
   }
   ```

2. **Create texture folder** in `textures/99/` with your PNG files

3. **Ensure texture files follow naming convention** (e.g., `face01.png`, `shirt01.png`)

### Adjusting UI Positioning

Edit the window positioning in `client.lua`:
- Window position (lines ~195-198)
- Button positions (lines ~265-275)
- Arrow positions (lines ~72-73, ~116-117)

## Database Schema

Required table structure:
```sql
CREATE TABLE characters (
    id INT PRIMARY KEY,
    skin INT,
    clothes LONGTEXT,  -- JSON formatted string
    ...other columns
);
```

Example clothes data stored in database:
```json
{
    "Face": 2,
    "Shirt": 3,
    "Pants": 1,
    "Shoes": 0,
    "Gloves": 0
}
```

## API Exports

### Client Exports

```lua
exports.customization:renderCharacterCustomization(thePed, skinModel)
-- Display the customization UI for a specific ped and skin

exports.customization:resetCharacterCustomization(thePed)
-- Reset and destroy the customization UI

exports.customization:getCreationClothes()
-- Return table of currently selected clothes {clothes table}
```

### Server Exports

```lua
exports.customization:loadCharacter(element, clothes)
-- Load and apply saved clothes to a player
```

## Support & Tips

- **Textures must be DXT5 format** for proper shader application
- **All texture files must be PNG** format
- **Sound file must be MP3** format
- **Test with multiple players** to ensure proper synchronization
- **Keep textures optimized** to reduce resource file size
- **Player must have money in their account** before approaching the ped

## License

This resource is free to use and modify for MTA servers.

## Credits

- Built for MTA DeathmMatch servers
- Uses DGS (DX GUI System) for UI
- Compatible with standard MTA MySQL module

---

For issues, questions, or improvements, feel free to open an issue or submit a pull request!

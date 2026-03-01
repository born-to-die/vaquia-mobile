## Build

### Build with your own base

Use the application to export (BACKUP) the database - you will get the file "dataXX.db" 

*XX - this is an internal database index in the application storage*

Place the file in the application project directory, rename it to data.txt

#### If there was already an application (emulator)

In `BaseRepository:init()` change overwrite *false* to *true*:

```lua
copyFile("data.txt", nil, BaseRepository.dbFile, system.DocumentsDirectory, true)
```

> ⓘ If you leave the `overwrite: true`, the internal database will be constantly overwritten by the nested database in the app.

Change the variable (version++) value to the new database index

```lua
-- old:
BaseRepository.dbFile = "data23.db"
-- new:
BaseRepository.dbFile = "data24.db"
```

Build and run application

After return back *false* overwrite:

```lua
copyFile("data.txt", nil, BaseRepository.dbFile, system.DocumentsDirectory, false)
```

Database updated!

#### On a real device

On a real device, updating the app will leave the database unchanged (unless the index has changed: BaseRepository.dbFile and overwrite is false).

If you need to reset the database completely, uninstall the app completely and reinstall it.

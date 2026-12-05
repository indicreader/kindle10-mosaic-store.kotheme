return {
    ["bottom_bar_enabled"] = true,
    ["disable_animations"] = true,
    ["compact_mode"] = true,
    ["show_labels"] = true,
    ["bottom_bar_tabs"] = {
        "home",
        "library",
        "bookstore_open",
        "kotheme_store",
        "settings",
    },
    ["custom_actions"] = {
        ["bookstore_open"] = {
            ["id"] = "bookstore_open",
            ["label"] = "Store",
            ["title"] = "Store",
            ["icon"] = "bookstore",
            ["action"] = "bookstore_open",
            ["dispatcher_action"] = "bookstore_open",
            ["event"] = "BookStoreOpen",
        },
    },
}

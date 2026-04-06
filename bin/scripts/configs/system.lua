return {
    app = {
        server_addr = "127.0.0.1",
        server_port = 8241,
    },

    Text = {
        default_font_size       = 23.0, -- small 18
        standard_font_size      = 35,
        standard_long_box_width = 600,
        default_box_scale       = 0.65,
        line_skip               = 26.0,
    },

    Soldier = {
        size_ratio = 0.36,
        zprecision = 100,
        approaching_speed = 10.0,
    },

    render = {
        use_pixelart_scale = true,
    },

    MainMenuScene = {
        ground_size                = { hw = 64.0, hh = 128.0 },
        soldiers_num               = 24,
        soldiers_speed             = 15.0,

        -- distance from map center
        soldiers_from_cx           = {
            min = 50.0,
            max = 180.0,
        },
        -- distance from map top
        soldiers_from_cy           = {
            min = 64.0,
            max = 192.0
        },

        soldiers_float_dest_length = 45.0,
    },

    BattlefieldScene = {
        timer_refresh_interval_ms = 500
    }
}

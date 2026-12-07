load("encoding/json.star", "json")
load("render.star", "render")
load("schema.star", "schema")
load("time.star", "time")


def get_schema():
    palette = [
        "#FFFFFF",
        "#FF4FA3",
        "#FF7A36",
        "#FFD447",
        "#B7F34A",
        "#37D6A5",
        "#35D7E8",
        "#438BFF",
        "#A78BFA",
    ]
    return schema.Schema(
        version = "1",
        fields = [
            schema.Color(
                id = "weekday_color",
                name = "Weekday color",
                desc = "Color of the weekday at the top.",
                default = "#35D7E8",
                palette = palette,
            ),
            schema.Color(
                id = "day_color",
                name = "Day number color",
                desc = "Color of the large calendar date.",
                default = "#FFFFFF",
                palette = palette,
            ),
            schema.Color(
                id = "month_color",
                name = "Month color",
                desc = "Color of the month name.",
                default = "#FF7A36",
                palette = palette,
            ),
            schema.Color(
                id = "year_color",
                name = "Year color",
                desc = "Color of the year.",
                default = "#A7B0BE",
                palette = palette,
            ),
            schema.Toggle(
                id = "show_year",
                name = "Show year",
                desc = "Show or hide the year below the month.",
                default = True,
            ),
            schema.Location(
                id = "location",
                name = "Date location",
                desc = "Choose the location whose local date should be displayed.",
            ),
        ],
    )


def main(config):
    raw_location = config.get("location")
    location = None
    if type(raw_location) == "string":
        location = json.decode(raw_location, default = None)
    elif type(raw_location) == "dict":
        location = raw_location

    timezone = "America/Chicago"
    if type(location) == "dict":
        timezone = location.get("timezone") or timezone

    today = time.now().in_location(timezone)

    weekday_color = config.get("weekday_color") or "#35D7E8"
    day_color = config.get("day_color") or "#FFFFFF"
    month_color = config.get("month_color") or "#FF7A36"
    year_color = config.get("year_color") or "#A7B0BE"
    show_year = config.bool("show_year", True)

    items = [
        render.Text(
            content = today.format("Monday"),
            font = "CG-pixel-3x5-mono",
            color = weekday_color,
        ),
        render.Text(
            content = today.format("2"),
            font = "9x15",
            color = day_color,
        ),
        render.Text(
            content = today.format("January"),
            font = "CG-pixel-3x5-mono",
            color = month_color,
        ),
    ]

    if show_year:
        items.append(
            render.Text(
                content = today.format("2006"),
                font = "CG-pixel-3x5-mono",
                color = year_color,
            ),
        )

    return render.Root(
        child = render.Box(
            width = 64,
            height = 32,
            color = "#000000",
            child = render.Column(
                children = items,
                expanded = True,
                main_align = "center",
                cross_align = "center",
            ),
        ),
    )

package org.ichthys.abyss;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

final class ModuleChoices {
    static ModuleSpec.Setting stations(String choices, String defaults, boolean installed) throws Exception {
        return ModuleSpec.parse("""
                { id = "trial"; name = "Trial"; version = "1.0.0"; api = 1; runtime = "pure";
                  category = "music"; about = "Test"; menu = "menu.nix";
                  requires.features = [ "settings:set" ];
                  settings.stations = { type = "set"; label = "Stations"; choices = [ %s ]; %s };
                }
                """.formatted(choices, defaults),
                Set.of("abyss-app.nix", "menu.nix"),
                p -> "{ menu = 1; start = \"s\"; screens.s = { items = [ { label = \"A\"; goto = \"s\"; } ]; }; }",
                installed ? null : Set.of("settings:set")).setting("stations");
    }

    public static void main(String[] args) throws Exception {
        String a = "{ value = \"A\"; label = \"Ääni\"; }";
        String b = "{ value = \"B\"; label = \"Ääni\"; }";
        String def = "default = [ \"A\" ];";
        for (boolean installed : List.of(false, true)) {
            for (String choices : List.of("\"A\" " + b, a + b, "\"A\" \"a\"")) {
                var setting = stations(choices, def, installed);
                // The checkbox form initializes by membership and emits each checked row's value.
                List<String> result = new ArrayList<>();
                for (String[] choice : setting.choices) {
                    if (((List<?>) setting.def).contains(choice[0])) result.add(choice[0]);
                }
                if (!result.equals(setting.def) || setting.check(result) != null)
                    throw new AssertionError("invalid round trip " + result);
            }
            for (String choices : List.of("\"A\" \"A\"", "\"A\" " + a, a + b + a)) {
                for (String initial : List.of(def, "")) {
                    try {
                        stations(choices, initial, installed);
                        throw new AssertionError("accepted duplicate " + choices);
                    } catch (ModuleSpec.Invalid e) {
                        if (!e.getMessage().startsWith("abyss-app.nix:")
                                || !e.getMessage().contains("duplicate set value")) throw e;
                    }
                }
            }
        }
        System.out.println("Set choices: 6 default round trips, 12 duplicate refusals");
    }
}

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node

local filename = function()
  return vim.fn.expand("%:t:r")
end

local capitalize = function(args)
  return args[1][1]:gsub("^%l", string.upper)
end

return {
  s("rc", {
    t({ "interface " }),
    f(filename, {}),
    t({ "Props {", "  " }),
    i(1),
    t({ "", "}", "", "export function " }),
    f(filename, {}),
    t({ "({ " }),
    i(2),
    t({ " }: " }),
    f(filename, {}),
    t({ "Props) {", "  return (", "    <>", "      " }),
    i(0),
    t({ "", "    </>", "  );", "}" }),
  }),

  s("rcd", {
    t({ "interface " }),
    f(filename, {}),
    t({ "Props {", "  " }),
    i(1),
    t({ "", "}", "", "function " }),
    f(filename, {}),
    t({ "({ " }),
    i(2),
    t({ " }: " }),
    f(filename, {}),
    t({ "Props) {", "  return (", "    <>", "      " }),
    i(0),
    t({ "", "    </>", "  );", "}", "", "export default " }),
    f(filename, {}),
    t({ ";", "" }),
  }),

  s("rnc", {
    t({ "import { View } from 'react-native';", "" }),
    t({ "interface " }),
    f(filename, {}),
    t({ "Props {", "  " }),
    i(1),
    t({ "", "}", "", "export function " }),
    f(filename, {}),
    t({ "({ " }),
    i(2),
    t({ " }: " }),
    f(filename, {}),
    t({ "Props) {", "  return (", "    <View>", "      " }),
    i(0),
    t({ "", "    </View>", "  );", "}" }),
  }),

  s("rncd", {
    t({ "import { View } from 'react-native';", "" }),
    t({ "interface " }),
    f(filename, {}),
    t({ "Props {", "  " }),
    i(1),
    t({ "", "}", "", "function " }),
    f(filename, {}),
    t({ "({ " }),
    i(2),
    t({ " }: " }),
    f(filename, {}),
    t({ "Props) {", "  return (", "    <View>", "      " }),
    i(0),
    t({ "", "    </View>", "  );", "}", "", "export default " }),
    f(filename, {}),
    t({ ";", "" }),
  }),

  s("us", {
    t({ "const [" }),
    i(1, "state"),
    t({ ", set" }),
    f(capitalize, { 1 }),
    t({ "] = useState(" }),
    i(2),
    t({ ")", "" }),
  }),

  s("ust", {
    t({ "const [" }),
    i(1, "state"),
    t({ ", set" }),
    f(capitalize, { 1 }),
    t({ "] = useState<" }),
    i(2, "type"),
    t({ ">(" }),
    i(3),
    t({ ")", "" }),
  }),

  s("ue", {
    t({ "useEffect(() => {", "  " }),
    i(1),
    t({ "", "}, [" }),
    i(2),
    t({ "])", "" }),
  }),

  s("uer", {
    t({ "useEffect(() => {", "  " }),
    i(1),
    t({ "", "  return () => {", "    " }),
    i(2),
    t({ "", "  };", "}, [" }),
    i(3),
    t({ "])", "" }),
  }),

  s("uc", {
    t({ "const " }),
    i(1, "context"),
    t({ " = useContext(" }),
    i(2, "Context"),
    t({ ")", "" }),
  }),

  s("ur", {
    t({ "const " }),
    i(1, "ref"),
    t({ " = useRef<" }),
    i(2, "type"),
    t({ ">(" }),
    i(3, "null"),
    t({ ")", "" }),
  }),

  s("ucb", {
    t({ "const " }),
    i(1, "callback"),
    t({ " = useCallback((" }),
    i(2),
    t({ ") => {", "  " }),
    i(3),
    t({ "", "}, [" }),
    i(4),
    t({ "])", "" }),
  }),

  s("ume", {
    t({ "const " }),
    i(1, "value"),
    t({ " = useMemo(() => " }),
    i(2),
    t({ ", [" }),
    i(3),
    t({ "])", "" }),
  }),

  s("urd", {
    t({ "const [" }),
    i(1, "state"),
    t({ ", " }),
    i(2, "dispatch"),
    t({ "] = useReducer(" }),
    i(3, "reducer"),
    t({ ", " }),
    i(4),
    t({ ")", "" }),
  }),

  s("if", {
    t({ "interface " }),
    i(1, "Name"),
    t({ " {", "  " }),
    i(0),
    t({ "", "}", "" }),
  }),

  s("eif", {
    t({ "export interface " }),
    i(1, "Name"),
    t({ " {", "  " }),
    i(0),
    t({ "", "}", "" }),
  }),

  s("uq", {
    t({ "export function use" }),
    i(1, "Name"),
    t({ "() {", "  return useQuery({", "    queryKey: ['" }),
    i(2, "key"),
    t({ "'],", "    queryFn: () => " }),
    i(3),
    t({ ",", "  })", "}", "" }),
  }),

  s("um", {
    t({ "export function use" }),
    i(1, "Name"),
    t({ "() {", "  return useMutation({", "    mutationFn: (" }),
    i(2, "data"),
    t({ "}) => " }),
    i(3),
    t({ ",", "    onSuccess: () => {", "      " }),
    i(4),
    t({ "", "    },", "  })", "}", "" }),
  }),

  -- Supabase
  s("su", {
    t({ "import { createClient } from '@supabase/supabase-js'", "" }),
    t({ "const supabase = createClient(" }),
    t({ "  process.env.NEXT_PUBLIC_SUPABASE_URL!," }),
    t({ "  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!" }),
    t({ ")", "" }),
  }),

  s("sus", {
    t({ "supabase" }),
    t({ ".from('" }),
    i(1, "table"),
    t({ "').select('" }),
    i(2, "*"),
    t({ "')" }),
    i(0),
  }),

  s("susf", {
    t({ "supabase" }),
    t({ ".from('" }),
    i(1, "table"),
    t({ "').select('" }),
    i(2, "*"),
    t({ "').eq('" }),
    i(3, "column"),
    t({ "', " }),
    i(4),
    t({ ")" }),
    i(0),
  }),

  s("suss", {
    t({ "supabase" }),
    t({ ".from('" }),
    i(1, "table"),
    t({ "').select('" }),
    i(2, "*"),
    t({ "').eq('" }),
    i(3, "column"),
    t({ "', " }),
    i(4),
    t({ ").single()" }),
    i(0),
  }),

  s("sui", {
    t({ "supabase" }),
    t({ ".from('" }),
    i(1, "table"),
    t({ "').insert({", "  " }),
    i(2),
    t({ "", "}).select()" }),
    i(0),
  }),

  s("suu", {
    t({ "supabase" }),
    t({ ".from('" }),
    i(1, "table"),
    t({ "').update({", "  " }),
    i(2),
    t({ "", "}).eq('" }),
    i(3, "id"),
    t({ "', " }),
    i(4),
    t({ ").select()" }),
    i(0),
  }),

  s("sud", {
    t({ "supabase" }),
    t({ ".from('" }),
    i(1, "table"),
    t({ "').delete().eq('" }),
    i(2, "id"),
    t({ "', " }),
    i(3),
    t({ ")" }),
    i(0),
  }),
}

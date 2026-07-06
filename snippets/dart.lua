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
  -- StatelessWidget
  s("stless", {
    t({ "import 'package:flutter/material.dart';", "",
      "class " }),
    f(filename, {}),
    t({ " extends StatelessWidget {", "  const " }),
    f(filename, {}),
    t({ "({super.key});", "",
      "  @override",
      "  Widget build(BuildContext context) {",
      "    return " }),
    i(1, "Container()"),
    t({ ";",
      "  }",
      "}", "" }),
  }),

  -- StatefulWidget
  s("stful", {
    t({ "import 'package:flutter/material.dart';", "",
      "class " }),
    f(filename, {}),
    t({ " extends StatefulWidget {",
      "  const " }),
    f(filename, {}),
    t({ "({super.key});", "",
      "  @override",
      "  State<" }),
    f(filename, {}),
    t({ "> createState() => _" }),
    f(filename, {}),
    t({ "State();",
      "}", "",
      "class _" }),
    f(filename, {}),
    t({ "State extends State<" }),
    f(filename, {}),
    t({ "> {",
      "  @override",
      "  Widget build(BuildContext context) {",
      "    return " }),
    i(1, "Container()"),
    t({ ";",
      "  }",
      "}", "" }),
  }),

  -- StatelessWidget with const constructor
  s("stlessc", {
    t({ "class " }),
    f(filename, {}),
    t({ " extends StatelessWidget {",
      "  const " }),
    f(filename, {}),
    t({ "({\\n    super.key," }),
    i(1),
    t({ "  });", "",
      "  @override",
      "  Widget build(BuildContext context) {",
      "    return " }),
    i(2, "Container()"),
    t({ ";",
      "  }",
      "}", "" }),
  }),

  -- Scaffold
  s("scaffold", {
    t({ "Scaffold(",
      "  appBar: AppBar("),
    i(1, "title: const Text('Title')"),
    t({ ","),
    t({ "  ),",
      "  body: " }),
    i(2, "Center("),
    t({ ""),
    t({ "    child: " }),
    i(3, "Text('Hello')"),
    t({ ","),
    t({ "  )"),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Center
  s("center", {
    t({ "Center("),
    i(2),
    t({ "  child: " }),
    i(1),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Padding
  s("padding", {
    t({ "Padding("),
    i(3),
    t({ "  padding: const EdgeInsets.all(" }),
    i(1, "16"),
    t({ "),"),
    t({ "  child: " }),
    i(2),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Padding symmetric
  s("paddings", {
    t({ "Padding("),
    i(4),
    t({ "  padding: const EdgeInsets.symmetric("),
    t({ "    horizontal: " }),
    i(1, "16"),
    t({ ","),
    t({ "    vertical: " }),
    i(2, "8"),
    t({ ","),
    t({ "  ),"),
    t({ "  child: " }),
    i(3),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Padding only
  s("paddingo", {
    t({ "Padding("),
    i(4),
    t({ "  padding: const EdgeInsets.only("),
    t({ "    left: " }),
    i(1, "0"),
    t({ ","),
    t({ "    top: " }),
    i(2, "0"),
    t({ ","),
    t({ "    right: " }),
    i(1),
    t({ ","),
    t({ "    bottom: " }),
    i(2),
    t({ ","),
    t({ "  ),"),
    t({ "  child: " }),
    i(3),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Column
  s("column", {
    t({ "Column("),
    i(3),
    t({ "  children: ["),
    t({ "    " }),
    i(1),
    t({ ","),
    t({ "    " }),
    i(2),
    t({ ","),
    t({ "  ],"),
    t({ ")", "" }),
  }),

  -- Column with main/Cross axis
  s("columnc", {
    t({ "Column("),
    i(4),
    t({ "  mainAxisAlignment: MainAxisAlignment." }),
    i(1, "center"),
    t({ ","),
    t({ "  crossAxisAlignment: CrossAxisAlignment." }),
    i(2, "center"),
    t({ ","),
    t({ "  children: ["),
    t({ "    " }),
    i(3),
    t({ ","),
    t({ "  ],"),
    t({ ")", "" }),
  }),

  -- Row
  s("row", {
    t({ "Row("),
    i(3),
    t({ "  children: ["),
    t({ "    " }),
    i(1),
    t({ ","),
    t({ "    " }),
    i(2),
    t({ ","),
    t({ "  ],"),
    t({ ")", "" }),
  }),

  -- Row with main/Cross axis
  s("rowc", {
    t({ "Row("),
    i(4),
    t({ "  mainAxisAlignment: MainAxisAlignment." }),
    i(1, "center"),
    t({ ","),
    t({ "  crossAxisAlignment: CrossAxisAlignment." }),
    i(2, "center"),
    t({ ","),
    t({ "  children: ["),
    t({ "    " }),
    i(3),
    t({ ","),
    t({ "  ],"),
    t({ ")", "" }),
  }),

  -- Container
  s("container", {
    t({ "Container("),
    i(4),
    t({ "  width: " }),
    i(1, "100"),
    t({ ","),
    t({ "  height: " }),
    i(2, "100"),
    t({ ","),
    t({ "  color: " }),
    i(3, "Colors.blue"),
    t({ ","),
    t({ ")", "" }),
  }),

  -- SizedBox
  s("sizedbox", {
    t({ "SizedBox("),
    i(3),
    t({ "  width: " }),
    i(1, "double.infinity"),
    t({ ","),
    t({ "  height: " }),
    i(2, "16"),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Text
  s("text", {
    t({ "Text("),
    i(1, "'Hello'"),
    t({ "),", "" }),
  }),

  -- Text with style
  s("texts", {
    t({ "Text("),
    i(1, "'Hello'"),
    t({ ","),
    t({ "  style: Theme.of(context).textTheme." }),
    i(2, "bodyLarge"),
    t({ ","),
    t({ "),", "" }),
  }),

  -- GestureDetector
  s("gesture", {
    t({ "GestureDetector("),
    i(2),
    t({ "  onTap: () {"),
    t({ "    " }),
    i(1),
    t({ ";",
      "  },"),
    t({ "  child: " }),
    i(3),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Stack
  s("stack", {
    t({ "Stack("),
    i(3),
    t({ "  children: ["),
    t({ "    " }),
    i(1),
    t({ ","),
    t({ "    " }),
    i(2),
    t({ ","),
    t({ "  ],"),
    t({ ")", "" }),
  }),

  -- Positioned
  s("positioned", {
    t({ "Positioned("),
    i(5),
    t({ "  top: " }),
    i(1, "0"),
    t({ ","),
    t({ "  left: " }),
    i(2, "0"),
    t({ ","),
    t({ "  child: " }),
    i(3),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Expanded
  s("expanded", {
    t({ "Expanded("),
    i(2),
    t({ "  child: " }),
    i(1),
    t({ ","),
    t({ ")", "" }),
  }),

  -- Flexible
  s("flexible", {
    t({ "Flexible("),
    i(3),
    t({ "  flex: " }),
    i(1, "1"),
    t({ ","),
    t({ "  child: " }),
    i(2),
    t({ ","),
    t({ ")", "" }),
  }),

  -- ListView
  s("listview", {
    t({ "ListView("),
    i(3),
    t({ "  padding: const EdgeInsets.all(" }),
    i(1, "8"),
    t({ "),"),
    t({ "  children: ["),
    t({ "    " }),
    i(2),
    t({ ","),
    t({ "  ],"),
    t({ ")", "" }),
  }),

  -- ListView.builder
  s("listviewb", {
    t({ "ListView.builder("),
    i(4),
    t({ "  itemCount: " }),
    i(1, "items.length"),
    t({ ","),
    t({ "  itemBuilder: (context, index) {"),
    t({ "    return " }),
    i(2),
    t({ ";",
      "  },"),
    t({ ")", "" }),
  }),

  -- SizedBox.shrink
  s("shrink", {
    t({ "const SizedBox.shrink()", "" }),
  }),

  -- SizedBox height
  s("sbh", {
    t({ "const SizedBox(height: " }),
    i(1, "16"),
    t({ ")", "" }),
  }),

  -- SizedBox width
  s("sbw", {
    t({ "const SizedBox(width: " }),
    i(1, "16"),
    t({ ")", "" }),
  }),

  -- EdgeInsets.all
  s("edgei", {
    t({ "const EdgeInsets.all(" }),
    i(1, "16"),
    t({ ")", "" }),
  }),

  -- EdgeInsets.symmetric
  s("edges", {
    t({ "const EdgeInsets.symmetric("),
    t({ "  horizontal: " }),
    i(1, "16"),
    t({ ","),
    t({ "  vertical: " }),
    i(2, "8"),
    t({ ","),
    t({ ")", "" }),
  }),

  -- EdgeInsets.only
  s("edgeo", {
    t({ "const EdgeInsets.only("),
    t({ "  left: " }),
    i(1, "0"),
    t({ ","),
    t({ "  top: " }),
    i(2, "0"),
    t({ ","),
    t({ "  right: " }),
    i(3, "0"),
    t({ ","),
    t({ "  bottom: " }),
    i(4, "0"),
    t({ ","),
    t({ ")", "" }),
  }),

  -- InkWell
  s("inkwell", {
    t({ "InkWell("),
    i(2),
    t({ "  onTap: () {"),
    t({ "    " }),
    i(1),
    t({ ";",
      "  },"),
    t({ "  child: " }),
    i(3),
    t({ ","),
    t({ ")", "" }),
  }),

  -- StreamBuilder
  s("streamb", {
    t({ "StreamBuilder<" }),
    i(1, "dynamic"),
    t({ ">("),
    i(3),
    t({ "  stream: " }),
    i(2),
    t({ ","),
    t({ "  builder: (context, snapshot) {"),
    t({ "    if (snapshot.connectionState == ConnectionState.waiting) {"),
    t({ "      return const CircularProgressIndicator();"),
    t({ "    }", ""),
    t({ "    return " }),
    i(4),
    t({ ";",
      "  },"),
    t({ ")", "" }),
  }),

  -- FutureBuilder
  s("futureb", {
    t({ "FutureBuilder<" }),
    i(1, "dynamic"),
    t({ ">("),
    i(3),
    t({ "  future: " }),
    i(2),
    t({ ","),
    t({ "  builder: (context, snapshot) {"),
    t({ "    if (snapshot.connectionState == ConnectionState.waiting) {"),
    t({ "      return const CircularProgressIndicator();"),
    t({ "    } else if (snapshot.hasError) {"),
    t({ "      return Text('Error: \${snapshot.error}');"),
    t({ "    }", ""),
    t({ "    return " }),
    i(4),
    t({ ";",
      "  },"),
    t({ ")", "" }),
  }),

  -- SingleChildScrollView
  s("scrollv", {
    t({ "SingleChildScrollView("),
    i(2),
    t({ "  padding: const EdgeInsets.all(" }),
    i(1, "16"),
    t({ "),"),
    t({ "  child: " }),
    i(3),
    t({ ","),
    t({ ")", "" }),
  }),

  -- SafeArea
  s("safearea", {
    t({ "SafeArea("),
    i(2),
    t({ "  child: " }),
    i(1),
    t({ ","),
    t({ ")", "" }),
  }),

  -- TextEditingController
  s("tec", {
    t({ "final TextEditingController " }),
    i(1, "controller"),
    t({ " = TextEditingController();", "" }),
  }),

  -- FocusNode
  s("focusn", {
    t({ "final FocusNode " }),
    i(1, "focusNode"),
    t({ " = FocusNode();", "" }),
  }),

  -- GlobalKey
  s("globalk", {
    t({ "final GlobalKey<" }),
    i(1, "FormState"),
    t({ "> " }),
    i(2, "formKey"),
    t({ " = GlobalKey<" }),
    i(1),
    t({ ">();", "" }),
  }),

  -- Navigator.push
  s("navpush", {
    t({ "Navigator.push("),
    i(2),
    t({ "  context,"),
    t({ "  MaterialPageRoute("),
    t({ "    builder: (context) => " }),
    i(1),
    t({ ","),
    t({ "  ),"),
    t({ ")", "" }),
  }),

  -- Navigator.pushReplacement
  s("navrep", {
    t({ "Navigator.pushReplacement("),
    i(2),
    t({ "  context,"),
    t({ "  MaterialPageRoute("),
    t({ "    builder: (context) => " }),
    i(1),
    t({ ","),
    t({ "  ),"),
    t({ ")", "" }),
  }),

  -- Navigator.pop
  s("navpop", {
    t({ "Navigator.pop(context);", "" }),
  }),

  -- ========================================
  -- Riverpod snippets
  -- ========================================

  -- Provider
  s("provider", {
    t({ "final " }),
    i(1, "counter"),
    t({ "Provider = Provider<" }),
    i(2, "int"),
    t({ ">((ref) {"),
    t({ "  return " }),
    i(3, "0"),
    t({ ";",
      "});", "" }),
  }),

  -- StateProvider
  s("stateprovider", {
    t({ "final " }),
    i(1, "counter"),
    t({ "StateProvider = StateProvider<" }),
    i(2, "int"),
    t({ ">((ref) {"),
    t({ "  return " }),
    i(3, "0"),
    t({ ";",
      "});", "" }),
  }),

  -- StateNotifierProvider
  s("statenotifier", {
    t({ "final " }),
    i(1, "todo"),
    t({ "StateNotifierProvider = StateNotifierProvider<" }),
    f(capitalize, { 1 }),
    t({ "Notifier, " }),
    i(2, "List<Todo>"),
    t({ ">>((ref) {"),
    t({ "  return " }),
    f(capitalize, { 1 }),
    t({ "Notifier();",
      "});", "" }),
  }),

  -- StateNotifier
  s("statenotifierclass", {
    t({ "class " }),
    f(capitalize, { 1 }),
    t({ "Notifier extends StateNotifier<" }),
    i(2, "List<Todo>"),
    t({ "> {",
      "  " }),
    f(capitalize, { 1 }),
    t({ "Notifier() : super(" }),
    i(3, "[]"),
    t({ ");", "",
      "  void " }),
    i(4, "add"),
    t({ "(" }),
    i(5),
    t({ ") {"),
    t({ "    state = [...state, " }),
    i(6),
    t({ "];"),
    t({ "  }",
      "}", "" }),
  }),

  -- FutureProvider
  s("futureprovider", {
    t({ "final " }),
    i(1, "data"),
    t({ "FutureProvider = FutureProvider<" }),
    i(2, "List<Todo>"),
    t({ ">((ref) async {",
      "  return " }),
    i(3, "fetchTodos()"),
    t({ ";",
      "});", "" }),
  }),

  -- StreamProvider
  s("streamprovider", {
    t({ "final " }),
    i(1, "data"),
    t({ "StreamProvider = StreamProvider<" }),
    i(2, "List<Todo>"),
    t({ ">((ref) async* {",
      "  yield " }),
    i(3, "fetchTodos()"),
    t({ ";",
      "});", "" }),
  }),

  -- NotifierProvider (Riverpod 2.x)
  s("notifierprovider", {
    t({ "final " }),
    i(1, "counter"),
    t({ "NotifierProvider = NotifierProvider<" }),
    f(capitalize, { 1 }),
    t({ "Notifier, " }),
    i(2, "int"),
    t({ ">>("),
    t({ "  " }),
    f(capitalize, { 1 }),
    t({ "Notifier.new,"),
    t({ ");", "" }),
  }),

  -- Notifier class
  s("notifierclass", {
    t({ "class " }),
    f(capitalize, { 1 }),
    t({ "Notifier extends Notifier<" }),
    i(2, "int"),
    t({ "> {",
      "  @override",
      "  " }),
    i(2),
    t({ " build() {"),
    t({ "    return " }),
    i(3, "0"),
    t({ ";",
      "  }", "",
      "  void " }),
    i(4, "increment"),
    t({ "() {"),
    t({ "    state++;"),
    t({ "  }",
      "}", "" }),
  }),

  -- AsyncNotifierProvider
  s("asyncnotifier", {
    t({ "final " }),
    i(1, "data"),
    t({ "AsyncNotifierProvider = AsyncNotifierProvider<" }),
    f(capitalize, { 1 }),
    t({ "Notifier, " }),
    i(2, "List<Todo>"),
    t({ ">>("),
    t({ "  " }),
    f(capitalize, { 1 }),
    t({ "Notifier.new,"),
    t({ ");", "" }),
  }),

  -- Consumer
  s("consumer", {
    t({ "Consumer("),
    i(2),
    t({ "  builder: (context, ref, child) {"),
    t({ "    final " }),
    i(1, "value"),
    t({ " = ref.watch(" }),
    i(3),
    t({ ");", ""),
    t({ "    return " }),
    i(4),
    t({ ";",
      "  },"),
    t({ ")", "" }),
  }),

  -- ConsumerWidget
  s("consumerwidget", {
    t({ "import 'package:flutter/material.dart';",
      "import 'package:flutter_riverpod/flutter_riverpod.dart';", "",
      "class " }),
    f(filename, {}),
    t({ " extends ConsumerWidget {",
      "  const " }),
    f(filename, {}),
    t({ "({super.key});", "",
      "  @override",
      "  Widget build(BuildContext context, WidgetRef ref) {",
      "    final " }),
    i(1, "value"),
    t({ " = ref.watch(" }),
    i(2),
    t({ ");", ""),
    t({ "    return " }),
    i(3, "Container()"),
    t({ ";",
      "  }",
      "}", "" }),
  }),

  -- ConsumerStatefulWidget
  s("consumerstful", {
    t({ "import 'package:flutter/material.dart';",
      "import 'package:flutter_riverpod/flutter_riverpod.dart';", "",
      "class " }),
    f(filename, {}),
    t({ " extends ConsumerStatefulWidget {",
      "  const " }),
    f(filename, {}),
    t({ "({super.key});", "",
      "  @override",
      "  ConsumerState<" }),
    f(filename, {}),
    t({ "> createState() => _" }),
    f(filename, {}),
    t({ "State();",
      "}", "",
      "class _" }),
    f(filename, {}),
    t({ "State extends ConsumerState<" }),
    f(filename, {}),
    t({ "> {",
      "  @override",
      "  Widget build(BuildContext context) {",
      "    final " }),
    i(1, "value"),
    t({ " = ref.watch(" }),
    i(2),
    t({ ");", ""),
    t({ "    return " }),
    i(3, "Container()"),
    t({ ";",
      "  }",
      "}", "" }),
  }),

  -- ref.watch
  s("refwatch", {
    t({ "ref.watch(" }),
    i(1),
    t({ ")", "" }),
  }),

  -- ref.read
  s("refread", {
    t({ "ref.read(" }),
    i(1),
    t({ ")", "" }),
  }),

  -- ref.listen
  s("reflisten", {
    t({ "ref.listen(" }),
    i(1),
    t({ ", (previous, next) {"),
    t({ "  " }),
    i(2),
    t({ ";",
      "});", "" }),
  }),

  -- ref.invalidate
  s("refinvalidate", {
    t({ "ref.invalidate(" }),
    i(1),
    t({ ");", "" }),
  }),

  -- WidgetRef
  s("widgetref", {
    t({ "WidgetRef ref", "" }),
  }),
}

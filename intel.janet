# Pure-Janet JetBrains-style language intelligence for html.

(def- html-keywords ["<!DOCTYPE html>" "html" "head" "body" "div" "span" "section" "article" "header" "footer" "nav" "main" "script" "style" "link" "meta" "title" "form" "input" "button" "a" "img" "ul" "ol" "li" "table" "thead" "tbody" "tr" "td" "th"])
(def- html-stdlib ["class=\"\"" "id=\"\"" "href=\"\"" "src=\"\"" "alt=\"\"" "type=\"\"" "name=\"\"" "value=\"\""])
(def- html-symbol-rules [["<section " "module"] ["<template " "module"]])
(def- html-import-prefixes ["<script src=" "<link rel="])

(lang-intel/define "html"
  {:keywords html-keywords
    :completions (janet-intel/context-completions "html" html-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "html" buf path text html-symbol-rules html-import-prefixes))
    :hover (janet-intel/hover-with-ast "html")
    :inspections [(janet-intel/todo-inspection "html")
                  (janet-intel/trailing-ws-inspection "html")]
    :intentions [(janet-intel/flip-eq-intention "html")
                 (janet-intel/doc-comment-intention "html" "<!--")]})

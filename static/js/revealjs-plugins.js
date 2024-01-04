{src: 'mde-languages.min.js', async:true, callback: function() { 
    hljs.registerLanguage('ocl', window.hljsDefineOCL);
    hljs.initHighlightingOnLoad(); }}
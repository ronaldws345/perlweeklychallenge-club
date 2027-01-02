#!/usr/bin/env node

import { test } from 'node:test';
import assert from 'node:assert/strict';

function abbrevLen(s) {
    if (  typeof s !== 'string' ||
          ! /^[a-z]*$/.test(s)  ) {
        throw new Error('invalid input string for abbrevLen');
    }

    return s.replace(/^(.)(.+)(.)$/, 
        (_, char_first, second, char_last) =>
        `${char_first}${second.length}${char_last}`
    )
}

const examples = [
    { in: 'a',                    out: 'a'    },
    { in: 'dig',                  out: 'd1g'  },
    { in: 'internationalization', out: 'i18n' },
    { in: 'weekly',               out: 'w4y'  },
    { in: 'perl',                 out: 'p2l'  },
    { in: 'challenge',            out: 'c7e'  },
];

for (const ex of examples) {
    test(`${ex.in} abrev ${ex.out}`, () => {
        assert.strictEqual(abbrevLen(ex.in), ex.out);
    });
}

const invalid = ['345', "can't", undefined];

for (const i of invalid) {
    test(`invalid param ${i ?? 'undef'}`, () => {
        assert.throws(
            () => abbrevLen(i),
            /\binvalid\b.*\bstring\b/
        );
    });
}

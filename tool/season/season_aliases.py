#!/usr/bin/env python3
"""Prints the <activity-alias> entries for AndroidManifest.xml: python3 tool/season/season_aliases.py"""
SEASONS = ['ramadan', 'eid', 'shamnesim', 'newyear', 'backtoschool', 'coast']
ALIAS = '''        <activity-alias
            android:name=".{name}"
            android:targetActivity=".HomeActivity"
            android:enabled="{on}"
            android:exported="true"
            android:icon="@mipmap/{icon}">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity-alias>'''
print('''        <!-- The launcher icons, one alias each; HomeActivity turns one on at a time. `.MainActivity` keeps the old
             activity's name, so the icon stays where people put it on their home screen.
             Never remove or rename an alias: a phone showing it would lose the app's icon on update. -->''')
print(ALIAS.format(name='MainActivity', on='true', icon='ic_launcher'))
for s in SEASONS:
    print(ALIAS.format(name='Icon' + s.capitalize(), on='false', icon='ic_' + s))

<?php
// This file is part of Moodle - http://moodle.org/
//
// Moodle is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// Moodle is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with Moodle.  If not, see <http://www.gnu.org/licenses/>.

namespace theme_adaptable;

/**
 * @package theme_adaptable
 * @copyright 2026 Vidya Mantra EduSystems Pvt. Ltd.
 * @license http://www.gnu.org/copyleft/gpl.html GNU GPL v3 or later
 * @coversNothing
 */
final class footer_position_test extends \advanced_testcase {
    /** Both layouts emit the configured HTML exactly once, inside the scrolling page. */
    public function test_end_html_precedes_page_close(): void {
        foreach (['footer', 'nofooter'] as $name) {
            $template = file_get_contents(__DIR__ . '/../templates/' . $name . '.mustache');
            $marker = '{{{output.standard_end_of_body_html}}}';
            $this->assertSame(1, substr_count($template, $marker), $name);
            $end = strpos($template, '</div>{{! End #page. }}');
            $this->assertNotFalse($end, $name);
            $this->assertLessThan($end, strpos($template, $marker), $name);
            if ($name === 'footer') {
                $this->assertStringContainsString('</footer>', strstr($template, $marker, true));
            }
        }
    }
}

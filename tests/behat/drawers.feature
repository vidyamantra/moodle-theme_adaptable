@theme @theme_adaptable
Feature: Open drawers do not cover the course content
  In order to edit a course with the course index and the blocks open
  As a teacher
  I need the content to stay clear of both drawers

  @javascript
  Scenario: Section controls stay usable on a wide screen with both drawers open
    Given the following config values are set as admin:
      | theme | adaptable |
    And the following "courses" exist:
      | fullname | shortname | format | numsections |
      | Course 1 | C1        | topics | 5           |
    And I log in as "admin"
    And I change the viewport size to "1920x900" without runtime scaling
    When I am on "Course 1" course homepage with editing mode on
    Then "#theme_adaptable-drawers-courseindex" "css_element" should be visible
    And "#theme_adaptable-drawers-sidepost" "css_element" should be visible
    # The click fails if a drawer covers the control.
    And I click on "li.section[data-number='0'] [data-for='sectiontoggler']" "css_element"
    And "li.section[data-number='0'] [data-for='sectiontoggler'][aria-expanded='false']" "css_element" should exist

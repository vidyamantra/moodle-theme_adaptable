@theme @theme_adaptable @javascript
Feature: Reach extra footer links on a long course page
  As a course user
  I need the hosting link to scroll with the content so I can click it

  Scenario Outline: Follow the hosting link on a course at <viewport>
    Given the following config values are set as admin:
      | theme                | adaptable                                                             |
      | additionalhtmlfooter | <div><a id="hosting-test" href="#page">Hosting test link</a></div> |
    And the following "courses" exist:
      | fullname | shortname | format | numsections |
      | Course   | C1        | topics | 20          |
    And I change the viewport size to "<viewport>" without runtime scaling
    And I am on the "C1" "Course" page logged in as "admin"
    Then "Hosting test link" "link" should exist in the "#page" "css_element"
    When I click on "Hosting test link" "link"
    Then "#page" "css_element" should be visible

    Examples:
      | viewport |
      | 390x800  |
      | 800x800  |
      | 1106x800 |
      | 1440x900 |

> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-use-rich-text-editor/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Use Rich Text Editor
The Wearable-Optimized Round Screen Note Editor is a specialized version of the Quick Note Editor designed specifically for round-screen wearable devices. It features circular UI components, safe area padding to prevent content clipping, and scrollable layout optimized for small circular displays. The application maintains all rich text editing and drawing capabilities while ensuring a natural user experience on round screens.

# Preview
<div>
  <img src="./screenshots/output1.png" width="24%"/> 
  <img src="./screenshots/output2.png" width="24%"/>
  <img src="./screenshots/output4.png" width="24%"/>
  <img src="./screenshots/output3.png" width="24%"/>
</div>

# Use Cases
This module is ideal for round-screen smartwatches where standard rectangular UI layouts cause content clipping at screen edges. It is perfect for note-taking applications, quick editors, and any text input scenarios on circular wearable displays where maintaining content visibility and usability is critical.

# Tech Stack

- **Languages**: ArkTS, TypeScript
- **Frameworks**: HarmonyOS SDK 5.1.0(18)
- **Tools**: DevEco Studio Version 5.1.0.842
- **Libraries**: @kit.BasicServicesKit, @kit.ArkUI

# Directory Structure
```
entry/src/main/ets/
|---entryability
|   |---EntryAbility.ets
|---entrybackupability
|   |---EntryBackupAbility.ets
|---pages
|   |---Index.ets
```

# Constraints and Restrictions

## Supported Device
- Huawei Watch 5

# LICENSE

Round Form Task Navigator is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
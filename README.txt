Toolkit for transferring labels and changing labels to transferred labels in .xpo file

step 1
get source label file and destination label file

step 2.1
edit parameters and run transfer_labels_with_offset.ps1, example:

$sourcePrefix = "@EVE"
$destinationPrefix = "@ARC"
$startOffset = 10000

you need to provide prefixes of source and destination and starting point of adding new labels
in this example first label created will be @ARC10000

step 2.2
backup label file existing in Dynamics AX and import label file created in step 2.1

step 3
edit parameters and run map_labels.ps1, example:

$sourceFileLeftMap = "eve_labels.ald"
$destinationFileRightMap = "AxARCpl.ald"
$outputFile = "eve_to_arc_mapping.csv"

this will create file linking labels from source file to labels in the destination file and save it as .csv file specified in $outputFile.
this will be necessary for step 4.

step 4.1
edit and run replace_labels_in_project_with_mapping.ps1, example:

$inputFile = "LabelTryhardChanged.xpo"        
$mappingFile = "eve_to_arc_mapping10.csv" 
$outputFile = "LabelTryhardChangedProcessed.xpo"

this will replace old labels with new based on mapping file created in previous step in .xpo file.
after that .xpo is ready to import.

step 4.2
backup project from Dynamics AX and import project created in step 4.1
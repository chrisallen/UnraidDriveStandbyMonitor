<?
#Pull some default data
libxml_use_internal_errors(true); # Suppress any warnings from xml errors.

$scriptName = "DriveStandbyMonitor";
$docroot = $docroot ?? ($_SERVER['DOCUMENT_ROOT'] ?? '');
$docroot = $docroot ?: '/usr/local/emhttp';
$pluginRoot = "$docroot/plugins/$scriptName";

header('Content-Type: application/json; charset=utf-8');

if ( ($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST' ) {
    http_response_code(405);
    header('Allow: POST');
    echo json_encode([ "result" => 1, "error" => "method_not_allowed" ]);
    exit;
}

require_once( "$pluginRoot/includes/page.php" );

$DB = new DSMDB( $DB_FILE );
$DB->resetDB();

$data = array( "result" => 0 );
echo json_encode($data);
?>

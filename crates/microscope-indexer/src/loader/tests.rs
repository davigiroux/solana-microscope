use super::*;

/// carbon-cli takes the IDL's address over `--program-id`, and a decoder built
/// for another address ignores every real loader instruction.
#[test]
fn the_generated_decoder_targets_the_deployed_loader() {
    assert_eq!(
        LOADER_ID.to_string(),
        "BPFLoaderUpgradeab1e11111111111111111111111"
    );
}

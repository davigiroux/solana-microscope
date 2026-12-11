use carbon_loader_v3_program_decoder::PROGRAM_ID as LOADER_ID;
use solana_pubkey::Pubkey;

pub fn programdata_address(program_id: &Pubkey) -> Pubkey {
    Pubkey::find_program_address(&[program_id.as_ref()], &LOADER_ID).0
}

#[cfg(test)]
mod tests;

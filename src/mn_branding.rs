use base::config::keys;
use hbb_common::config;

const APP_NAME: &str = "MN-Suporte";
const RENDEZVOUS_SERVER: &str = "suporte.mninformatica.com.br";
const RELAY_SERVER: &str = "suporte.mninformatica.com.br";
const SERVER_KEY: &str = "r6gDmrwRIaB1TuFBRlqZbL7whxDSF7m0vay957S2llQ=";
const API_SERVER: &str = "https://suporte.mninformatica.com.br";

pub fn apply() {
    *config::APP_NAME.write().unwrap() = APP_NAME.to_owned();
    let mut settings = config::OVERWRITE_SETTINGS.write().unwrap();
    settings.insert(
        keys::OPTION_CUSTOM_RENDEZVOUS_SERVER.to_owned(),
        RENDEZVOUS_SERVER.to_owned(),
    );
    settings.insert(
        keys::OPTION_RELAY_SERVER.to_owned(),
        RELAY_SERVER.to_owned(),
    );
    settings.insert(keys::OPTION_KEY.to_owned(), SERVER_KEY.to_owned());
    settings.insert(keys::OPTION_API_SERVER.to_owned(), API_SERVER.to_owned());
    drop(settings);
    config::BUILTIN_SETTINGS.write().unwrap().insert(
        keys::OPTION_HIDE_NETWORK_SETTINGS.to_owned(),
        "Y".to_owned(),
    );
    config::BUILTIN_SETTINGS
        .write()
        .unwrap()
        .insert("hide-powered-by-me".to_owned(), "Y".to_owned());
    config::DEFAULT_LOCAL_SETTINGS
        .write()
        .unwrap()
        .insert("theme".to_owned(), "dark".to_owned());
}

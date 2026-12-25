import * as path from 'path';
import * as vscode from 'vscode';

const library_key = 'workspace.library';
const runtime_key = 'runtime.version';
const lua_runtime = 'LuaJIT';

function normalize(value: string): string {
    return value.replace(/\\/g, '/').replace(/\/+$/, '').toLowerCase();
}

function belongs_to_extension(entry: string, extension_id: string): boolean {
    return normalize(entry).includes(`/${extension_id.toLowerCase()}-`) && normalize(entry).endsWith('/api');
}

async function register_library(context: vscode.ExtensionContext): Promise<boolean> {
    const config = vscode.workspace.getConfiguration('Lua');
    const current = config.inspect<string[]>(library_key)?.globalValue ?? [];
    const api_path = context.asAbsolutePath('api').split(path.sep).join('/');
    const others = current.filter(entry =>
        normalize(entry) !== normalize(api_path) && !belongs_to_extension(entry, context.extension.id));
    const next = [...others, api_path];

    if (next.length === current.length && next.every((entry, index) => entry === current[index])) {
        return false;
    }

    await config.update(library_key, next, vscode.ConfigurationTarget.Global);
    return true;
}

async function select_runtime(): Promise<void> {
    const config = vscode.workspace.getConfiguration('Lua');
    const setting = config.inspect<string>(runtime_key);
    const is_chosen = setting?.globalValue ?? setting?.workspaceValue ?? setting?.workspaceFolderValue;

    if (is_chosen === undefined) {
        await config.update(runtime_key, lua_runtime, vscode.ConfigurationTarget.Global);
    }
}

export async function activate(context: vscode.ExtensionContext): Promise<void> {
    context.subscriptions.push(
        vscode.commands.registerCommand('axeprime.openDocs', () =>
            vscode.env.openExternal(vscode.Uri.parse('https://lua.axeprimecs.com'))));

    try {
        await select_runtime();
        if (await register_library(context)) {
            vscode.window.setStatusBarMessage('Axe Prime Lua API loaded', 4000);
        }
    } catch (error) {
        const reason = error instanceof Error ? error.message : String(error);
        vscode.window.showErrorMessage(`Axe Prime could not update the Lua settings: ${reason}`);
    }
}

export function deactivate(): void { }

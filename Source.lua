local network = getsenv(game.ReplicatedStorage.Framework.Client.Network)
debug.setupvalue(network.remote, 2, true)
debug.setupvalue(network.onAdded, 2, true)

for remoteType: string, remoteTable: {[number]: {[string]: RemoteFunction | RemoteEvent | UnreliableRemoteEvent}} in next, debug.getupvalue(network.remote, 1) do    
    for remoteName: string, remoteInstance: RemoteFunction | RemoteEvent | UnreliableRemoteEvent in next, remoteTable do
        remoteInstance.Name = remoteName
    end
end

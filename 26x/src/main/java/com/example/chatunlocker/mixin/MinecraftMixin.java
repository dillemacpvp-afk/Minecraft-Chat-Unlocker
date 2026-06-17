package com.example.chatunlocker.mixin;

import net.minecraft.client.Minecraft;
import net.minecraft.client.multiplayer.chat.ChatAbilities;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

@Mixin(Minecraft.class)
public class MinecraftMixin {
    @Inject(method = "computeChatAbilities", at = @At("HEAD"), cancellable = true)
    private void chatunlocker$forceChatEnabled(CallbackInfoReturnable<ChatAbilities> cir) {
        cir.setReturnValue(ChatAbilities.NO_RESTRICTIONS);
    }
}

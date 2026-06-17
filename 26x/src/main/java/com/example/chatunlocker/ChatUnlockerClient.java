package com.example.chatunlocker;

import net.fabricmc.api.ClientModInitializer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class ChatUnlockerClient implements ClientModInitializer {
    public static final Logger LOGGER = LoggerFactory.getLogger("chat-unlocker");

    @Override
    public void onInitializeClient() {
        LOGGER.info("Chat Unlocker loaded - account chat restrictions will be bypassed client-side.");
    }
}

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346017;
	b=CuuxI1InqBybziRzQ2Czu3isAhA66oWPTxBWW6SN1IqELNOdl4gngKmCsE3hKoSKN+68
	 RUq0uflPYgn0jHJ+HFT0EHtyv4XOkyGNurvO2XwGwoxTLIWGEYma0G5fSBNvFDP1Wu3nB
	 8MyZfCO5jiyNXkUUtSoPIUQ+WpJEJ16D2PxsMNZenzJ9WjBgaARlavEg25eFqL6vkWHmE
	 xMknia9UXMaPwu9Z39RbUlplO7v61bK/ifuyJBOpNnkGrf9Tgg7sf56L/AmnHidJLK5fQ
	 0buzsxaaMpzJX+ZtnUb/+5qRUZwq9Yq77YOsFIHtRDqTNnlQaVhguL9D8pqORpMnd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
	b=jvZ/0vGdH36SxzikdDcrLlPrY1WNE2+L043WEqBH7GJFoV0EfCBjdyIMdqg7hu9cQCDT
	 5GfRRH2X4YJtYp0DnyRJq3WwrhhSbfL2ChjI+CGyS2Aq2R4mYAjOIXiPCj6Wj4gOrRwGG
	 xiFA5dIRJjmOtZpRghk4yt2SY0oiKJX1sgJNEKGFD9NjvI9F9pgNwNDG0dK9IHIpB0AZf
	 nQ5pTVXS8Yh8ylN6RSCCi7256V4TMgPN+4UB4Da4Rbf/D5WnFws/GMreB107sEhCVFIDw
	 /KnjQOgxABfB3XZqkqPO5ltId5eSbxxGdr4lQ/0xlSYTT48faCVORYZxrAsQxbqr8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFrFg26R;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB72606A335
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 01:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB72606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFrFg26R
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1a4443407so2930175ad.3
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 17:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346016; x=1796950816; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=yFrFg26RDdh9H8S2VUC/wmYb/cd6lqWlI1sRR4zGCyUT/gFO7SojjJOK6o5Dg6MRki
         W+hErVddIaM6d4V9X3odNgxWUgxo33+b6/RxLSJprBjtirPrQBkKD+FyZfyCwy0HwLDw
         GN2O0K5lv/YANV5PTAFjU2wWbRt0FYPuyMy5Ev5/TwP2Ch10GuQQKZ9xi/oe9KlrP+6W
         qQTzRAf/14uRq4l1lyXKLGY74NbkUIpP64vs8yiK30uMvp1LEKVeAK8TMFL2Ik9Z4aZt
         MqPYaH2KRyoz/KdQVCgISyZ5mRV+wMON4oC3es9JgE7L21ujFgXDfbjcJfGyaprZONBI
         yxsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346016; x=1796950816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=1JhLDxgl9nnNyqDpjFcfmMSVcC3XeJSjhcFLzTfmvqBnzKIiSgptaSWXOZil6z+03e
         4drCqVTdn5qBHjY+ZYgIQglSSEt6Ja++iC50JJzbtG40K/BYyZRQyfSChcR0651SOerK
         DZZGAtumoriIsgS19BCMKCHy7L7fyxhbGnu95F1pg/nGpEcbwkm3dk1uGgVu06iTZHIT
         3RM241yEswgYc/5vtHw7Wi41PmfbQA4wx/3bQIijrXet/XSsLOFP6fmBsMcpcoAu+Zpu
         bus+gozEd/2dUN/tL73NcVZDC+uzA62UVG6klAWrEtZ/u8HBqQi7xyQvy63ds8o3vhAs
         aGtA==
X-Forwarded-Encrypted: i=1; AL+hErEuGX8BrAit0T2zKmM0CmVF7Pe9vUjFQtTtb3ZtJFlsMhmSzhWW7QQ5zr3VIQ21fuD6hlU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/+sI5tLddpiuoyxxj9lGDIuc3K3/snHa3zn2Yyv2fSEJxEp2a0
	rlC6xC52Yu0P6oSXueY1RCElYaOWqRJmnbx6wDcNKfd9Fs3Fjsk0z8IC
X-Gm-Gg: AZFdTZerM1GRxBhNmjwo0zBAl745xTitzE6PUG0+D8mCB2gvrIYQqALgI4SiQqMrEiv
	bE7PtPeuukt8PaEMVifRyY1znnATw3AKNvvIt1XXThNTRUWMwvTF9MdEdoupkYgiwkHWRN9k8h0
	0xFrcnys3EFZGreeMaMY7mC0SnSmLy4Y9zDI//8FYaYCTakYnndRM6Eq85cWsZlfUbsZ0dz+Xrh
	FEn50UYncyOupCjLKTj5KSsHvm63MkIQkKVee/mf/9zZml7+3HnqGTstowAR/1KJ/AGz2o5FwYV
	Ln7iolZMp5UyoFNknNegKau5I97EZhKN1gN77r0LM/RFdc0n1dUHUd+Dzt3jTkzq8ERMjy5q1b0
	4ZBQQc9Y5SwtQjgZiv66a0KGSKH7p6m82ISd2wwDrIPJifYHe5lZNnpl1EaQmawCQaYv+zeq5Xh
	486XmTsk3j5bm64rV3hFmy8AjKXhewFN+AzcYzfE4nrE1CrApQTwYb21Zd618PajDmOYhz2Hbj8
	kqznLzrPtXMpsFKNZ8E/pVUXENuIrJn7521vS14oWtk1qHbA+iCWIAsHctF4PrO4ixDZjKdYl/m
	TC1wWtM6+atq9QrrOlvijjM3+biOAJZEbr0z0U91HhaP9fAiJyyHekFNCNA=
X-Received: by 2002:a17:903:234f:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f1ba142861mr3146165ad.10.1796346016311;
        Thu, 03 Dec 2026 17:00:16 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:15 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Fri,  4 Dec 2026 08:59:04 +0800
Message-ID: <20261204005905.29740-9-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b..704713ad96 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3


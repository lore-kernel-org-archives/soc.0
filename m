Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784167;
	b=L9uWlZZStAzCcC0LABVA9xiVJIW39eozPR9/aF5gr3K6EciDfzDwuj4PLp1BDk2VH3m2
	 C3YCcdweYftjSweEWEujAMdziZ5c27fa4GS7HY9aKJq7pUu5iZA4Ze3Cwv3RUCgDeFuef
	 4Fd+GC9G26SQRkx8F8s2eMBYmltRsoFGMjORjyExCwlMtzD7wyI6zU8EqKm6+rc5offHQ
	 d+V6e/FOgztSOrCsxg54mw1O11VYZQ+TnwRxrl99GT9WTjL7+TetrECuVRTuECbDu/TVA
	 QWeTuem6lxk++Vu02vGZ5yLEog5UeUZPtlWhTdmeY0MRNH+PYKzJl4Pz1Px/BwE9Y9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
	b=v71av5Echn1fO+pz948x2fUBiDa2AtVYSvTD9ExF/SetRbqX5dhtBX6kCsCqbE5t4AD4
	 FSrthM6XDK9X7UtX638uXkSjSpVomYOAJCXMzvgGVDCYAR8I5VGT3KQEkiGJ8QCR87JgI
	 JKNu9QETkg+FXZWFkOyfz2uiGiHKvHsA2Or8Tj8Sq2cUm0HA0RQYvMBpNoZU7Fsr6go1j
	 c72rgZ78OMO8vxJwN1IIBP5ElYa20epbAk82g3kBI0swSPnvs8nXG3ypmmaJpAFidqOW2
	 Myqnd6T6p2kfMClHyEm/4Oi8XLuwtz4CTfRvNB7QCHNi/KWXoPH/UUFH9WzWXo1hV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPod1R3s;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E68D606A32D
	for <soc@lists.linux.dev>; Wed,  9 Dec 2026 02:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E68D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPod1R3s
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so185307b3a.0
        for <soc@lists.linux.dev>; Tue, 08 Dec 2026 18:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784167; x=1797388967; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=iPod1R3sQdk0pHIbaPVfX7ZpnBjldx7iXVEmvsThGnDska1/Pi1HFsOVr3YiJKpS5y
         T837HPum57NbvwfZzVXAz9rGCmK94c8HXk6pv+QL36x09PBhFa7rc14VhTg7/Wx+7zNm
         qJvxmohfzDAdFrPqOx+CG7aGvrI1nsMHEePHHkFSnpgT3rambTp0PskJwr7o8KAQxZP2
         ssjPUNS1RlHVWkVq16QRnE8/h/CxFGyP7TPt1cof8pSTQSCHI4p0ZAyWYK12e/n7PURA
         93Dat7HadfFwaYVozJs4fCoZT5dSqpSP4XhTTvgaC0ASKMH5MJiO4xp+Dg7sPigZ9eSt
         YEig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784167; x=1797388967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=JEPc6mWSGGyAB/sv0FbAqCjhRi2TNdnBhZnGXY6roQn1GGpW0xwaDI2j490nTk9/mn
         VH3RZqsgsCqQZhCZKQsQI2EPtZfVHbHuNumnUpfiCDRskOFiTcjyfqByybqZQZ9nPoxa
         fUtTtIUadfKQTI8qaNZs1hHogDXau85UchPVXxUwP9c+28l1V3mIc5vpLYltoEuTY2iC
         tZe1DJwJYgHW5JC+9ABKg4UH+yBUu/n/T+IcP44v7OMsLmEhRYyNcQg68x2Wd4w58/LP
         +vs2sA7CmjgncQJtHP3Xs49Lup1H94vEerJYeQ8z4fQBkw6fm4pDmBlpudUsk6pjPFVw
         7JMQ==
X-Forwarded-Encrypted: i=1; AL+hErHBbF584TypKrXTUKrD2Q/axUeOzBEBm9EfDdv+jU5PIz2Dbhb1i1q5n7WbC9IlzvQ4IvA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFkPQnwyxPdJaX02JhPjw5eJz1Bvel5gF5N7rigYqCT469Upyuk
	lqTNl4vE0vHOUS1B2Ltb0a+zhnKGP8mVIOOsBGuT+Qg0mB9OCO8HJs5y
X-Gm-Gg: AZFdTZcP6H3weKzUiyjcnFhCUb0Z6PtxViuizavWj5A7kv0s0wmmL829rKwhVP9BSkv
	G1DwBBqsmVF9xpZ/0HkRHVqMbpELpGoL4SlRpiO/RGTzceiMcvSybnmstqiN6Iq3RPhUFlH2utP
	0Um1ZiRp6NiJpN/UZwRJyeryI5nBIdM8f8cgD3L3hwYiaDrx+Ap3F4r02Jg08vPX5tTxTfUJIuX
	MnDJrUq15zuOFhMzs0Yx44nFcCZCiIQVDdy6EGcCSzgjbmOZFFbl9BHh2iG0PXeIGrm+GLxYjUO
	6lhwQV0TsdfrTOX5+YqwvB9KsX1nogRMf4HfYJRKgsEi+KUoYqsatA/mzHU+POJXlekUiuTdJC3
	K5FJ3ugchS9XxaYh/E6OdCeVZYlb5NiSln9/hmzwdVgkR+EiUYyX6g/rdJ5U+/w5Z+/jLrN3u5h
	A0fvx72SUa0H41QbLQzgWtFWHqN7iWHgO3jyj5ux4vc3I1Ak3k4Qx4Hl7W8BZvBq8MGbNbJdESt
	w4DR/uxBGRqUjBNJaXpOPT46Mnrbcmz91OJuCrbc468CkuAkpxXUmkO5vXTTU7jnlnsxnoglCAQ
	egyFnbBrsWaNrkBv4G/59u6JD+mMnM9zMir8Ocf7tn+53f3JjBCchJAY+gI=
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr1734550a91.57.1796784166767;
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm6772125a91.4.2026.12.08.18.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Wed,  9 Dec 2026 10:42:39 +0800
Message-ID: <20261209024239.38122-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179662867069.586375.1845603699771499087.b4-reply@b4>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <20261204005905.29740-8-idleassetsd@gmail.com> <179662867069.586375.1845603699771499087.b4-reply@b4>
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

Hi,

I previously wrote the DTS from bare-metal testing and the vendor SDK
and Gitee kernel tree, which carry this mistake. After getting access
to the E2000 programming manual (V0.8, Table 2-2) today and testing on
hardware, I found that 0x30840000-0x3087ffff is reserved and reads as
zero. Listing 0x30840000, 0x30850000, and 0x30860000 (GICC/GICH/GICV)
in the GIC node causes KVM to register vgic-v2@30860000 against a
reserved region.

In arch/arm64/boot/dts/phytium/pe2204.dtsi (gic: interrupt-controller@30800000):

-			reg = <0x0 0x30800000 0x0 0x20000>,
-			      <0x0 0x30880000 0x0 0x80000>,
-			      <0x0 0x30840000 0x0 0x10000>,
-			      <0x0 0x30850000 0x0 0x10000>,
-			      <0x0 0x30860000 0x0 0x10000>;
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;

I plan to send a v4 updating only patch 7/9 with this change. Before I
send it:
- Should I drop the Reviewed-by on patch 7/9?
- Would you prefer v4 to keep all 9 patches together, or split patch
  6/9 (perf) out separately?

Best regards,
Harry

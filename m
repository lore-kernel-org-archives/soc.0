Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895707;
	b=bbcxcD7is38caTNsBRGY6Q+QylCbIKAj6Ieq0umkOzVlfdoSEZUzWeerAPrvQBVr8oFF
	 bpFbGY1SCC1Xenbh0nMHYxaYjZmKDL7vbfLnbhAM7DnBs6xc5jS5kAhJQeyER6y7MqOFJ
	 OuGDuvVD7YHL0xS0DUdzQp4EfC9b8yBKsIwFQ8j2x016s2ayjZzIjXwgaGKZ9M1kKx8nD
	 gArBe9/ELeWqtJREbG3XpnAGEOkhTb1WK01y5N7SH8eCBgnTa9BJ1vPERl3jROKWbMPlt
	 b1XOrqOpNnSV9ufyKvqbET+RQ8Pux8LIZ/NGrQTFFsIT0iBiHrz+o40QCX7Gf7Ogmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
	b=aKIBCKsAog4U9tppn6KDokGtAM/4UXYZsNDWn4Q/pIsmXsibg8I8GjboUbRnCi0xsPWQ
	 ZE9OGLJkjd1kUBp4XPdgk15eaMM/l19LSY5Z9nOmkYa6P3Q5lwIBxsqkGk3f/VpCCn4tp
	 Y2o96QW8TpyWfDBPKeJN9uQa5pSeikhTlPHKnFyPGhHs2EL61vkVypN1/seiauXFlTI0/
	 0/LnFM7djuW2cdEyftyU1p2JFhAkl6Qxj3imfdxQ5Wwjg/IF0NN4VqV9BdmmmdNF8qCsC
	 GTpDMZLzt0wzeHxzHA5zFz5yVO5Dl+CKm6xIbkVtKZWtjD0x9MmYgC7Bm7fNwzEiiDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fHHeDC9P;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDFD606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 09:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fHHeDC9P
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f052ae3c86so11433625ad.1
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 01:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895706; x=1797500506; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=fHHeDC9PLdkQN4quj6Uxkk3sPrcQBBfm0nkjo/mYBx7M4kUN8vkR4inykf1v1xq6mj
         bS+uUxRGGr2Z3ZMYRUT45DvmITH7gekFkqE0C+hLEzLpss7A+kJqe/CydgRlVtseSmeA
         xAziNfs0/pmZcafZGS4J2hgi/bYa+Lgov5EYcc9PcokQVkAwCWrAtZNhnDPuHIlllBUT
         nk3BaM0wjCVtVQzb8ByfkTVbTwnWQPJ7yOlR6pAt8uQRI8qayTkIxgVhNH+9sN55MkoS
         XurVih0oVj2k3tS+csIX1L4gD9BtvZB7GYsJO4L+yx2Ppi1jDr6AKyf9UjjXulatMDHg
         8N0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895706; x=1797500506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=b8tNcAMdUIoBivdrJ/70yULR6I4MyR/IMRaioxvvBEmKiTH17Yy7/pgEveOhKXj22N
         Pe2BKBbtx6gLBoDbnFbXyiSvQn8cpj1kzy/I0HYuGqaBu91KszXal/QiMjLmMXSyViZ1
         lJypx7RDuY5RfsKXy7sTK9gUImqR9XQ6/GIRGCLik6LetJLhxrZwfm43C361v3Civ4IX
         0X4dREbWBgqlnRt0Ua++XetqTqrqZFvcwMYHdlv3KiEtpapGZl5jXgZqaJmlVsv5NqKg
         32LZYeXv55dyZyYC9+WetOPybna2W+Bayy3opu1lom7E5MDVUFr0U6HWQW4rtsIelOiK
         1NrA==
X-Forwarded-Encrypted: i=1; AL+hErEDQ7gwRnZVTDYKxSma5o7gvWcEUdiwQptW4Al6B4rPX0ggOKosP+BBjQFEg7JeKrdwH9k=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+2tdxOTIYBBvx2jBrwN95YVoCgPbbHnwEmpSTRI9AuP9Iukmc
	neAjJ2mho2515l1YqmO8fkyVzlw1wEAyLmpD24CAJdvVaWr2h70z98QTxXM8Lx4DjQ==
X-Gm-Gg: AZFdTZdKWrKMVlzVpiN5V+EcxjYLbK7La8zZv8pZ01IJC0t9NUhEMh84JNvTEkO5AKw
	60tiVEUY2eoXSkc79Dq5QiuLdEYFTe055F3UgLteSi+h59GTAsFNVeWvxYNY0sCiQReks+J94G0
	i8TC9ydz8h8ne+ilzAVJe7SDonpJTv1Z7u+PABao4U50jJv1RT1gi+lIkDxMwuUIlweB83AV3Df
	/OftYkS9FLrITtL7oqasZJFvaocMB6WWzetLF/AbTpL8X7V/6sgVB8rxXBk3bHt/acLj3+ujIT+
	rvBU+Y/mwgXk+x93SuCls8MGtbaAANyQ6aVLkgK10sGG7VWbwLYeweiywCQqRyZP6jMkI20wY0U
	7TIrORtS/ZfLMMtK/mfM6PlVuPG3IX1+1gS075l8HLaltzAo1H1NNjd7+59YmbR7kb5v5yPJ6je
	fzr8eH4uJIFzDFmHlVd71n3cftjUBtx+dbWWolEnIM7ZHQg7Qz4qokcDm11lttRf+XbAVXCUPQz
	k+GzlCaINvx4yVhIBdHlaX+oyTt9BtYjCHnHkvfjiPe+rhr4+wSxKKXKTHT76NajzGAvB6QiII0
	B/qiT/goy9vEsUGkJIm8pA0zPafV2bBz295baNk8/k+n1zbz3gpGMPaZoVQxufAqMxyePdYh6LP
	eStjyf5CNSA6UWRty3p1Rk2VxRm36DNKj3MI58EU8
X-Received: by 2002:a17:902:e788:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f42c55e88fmr54329695ad.19.1796895706593;
        Thu, 10 Dec 2026 01:41:46 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm36450655ad.8.2026.12.10.01.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:45 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:39 +0700
Message-ID: <20261210094139.870791-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info> <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau> <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > If a revert is what happens: can I ask whomever will take care of
> > getting the actual fix upstream to Cc me on any discussions and
> > preferably include a patch re-reverting the defconfig change in their
> > series?
>
> Sure. Can you maybe quickly mention which "defconfig change" you mean
> exactly, I looked and was not totally sure which one your meant. Or
> James: do you known which one Bart meant exactly? Then it would likely
> be good if you could submit a v2 that with a second patch that reverts
> said defconfig change for now.

Hi Thorsten,

Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).

I think Bart was wanting me to include a revert of this revert in a v2
of my onboard_usb_dev patches, but I don't think that works: the
onboard_usb_dev fix goes through the USB tree and is a candidate for
stable, whereas the re-revert belongs in the soc tree and should not
go to stable.

I'm happy to send the re-revert to the soc tree myself, once the
onboard_usb_dev fix is in mainline.

James

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913329;
	b=plNbQS5P7lU0JaqNzeBzVpPI5TKM5iUa/HEh3zzvZmB0poHsEwsGjL0LBbADcyGSGLZ3
	 pPZbhFLfGSopS/e/0F+LFOgS5895l3+zQcbnWHD97V0183CDvhXrTzti9RCyn/8bTANip
	 /Vk05DkX/szE6Xp+sZyluDFcfv5B4+hmIfkk0MEGH7z0DKSBm4e8aRsnxSsM6wxYB0Tf7
	 sa7ZlYIm6F2qDhkfy0fxDoKk2J1sW8VQ2igvqtpwu0pfag+/YFw8MtHp8gTH83f/+9EZa
	 2uDHj+yBTtP1UlCvma3XxxYuyQSxXsYqkwpAKxLcIQdnnMf4/GemMv++Y6ZwGcV/ArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913329;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=+15jOH87+4wEdpck4NlcQpNkcblzbgvacJYNwaEGnOU=;
	b=vrtVyorlPDmB0R5VG7fdYtzY4YPBZ1K5LEAZ9vmiHwaW1A1yVti2lZGuRUTeR2yaJmpK
	 RyPqhukLo87iPNAXylR+7oajw4ggfw0WjjicBgm3hVryUDZfn2LIgrQM87JKIO1tD87WU
	 OHEaTlo8E197qJ/hbh/S2CicQQCdO7lctwHfQKH07oseekWXPbd/F6mMDoyUj6XFzMgu9
	 N8g16lerKMd+4JF3aJsRLhhQ5sRkRB8coMzxF3DWYnxNvsAavCXKsfjO0LRiusR1dfM+U
	 o6NI2+HPDDKrUNqDNhMvFUm+iDkE7sxuYW1UTxWw7bTQsEyzD+9vfyI5ETTZIfpEjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eulvq6hr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC51606A325
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 14:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eulvq6hr
Received: by smtp.kernel.org (Postfix)
	id 9BE941F00A06; Thu, 10 Dec 2026 14:35:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8399E1F0092B
	for <soc@kernel.org>; Thu, 10 Dec 2026 14:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913329;
	bh=+15jOH87+4wEdpck4NlcQpNkcblzbgvacJYNwaEGnOU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Eulvq6hrl6P+dH/6+tSUEz2hJWWQEfwD0Olsdi3Xjjo2tGWrH38DU53TeEkv7yAUD
	 8odLJHg16X1eFQqH5UGK17oqxwoWMTi4hHqabUh5VZs8FVpt7lExw/00xeDq4N0a1+
	 mdCeAQvvrZnofB0ozoO09GVTZCboftm6n6Mu2VOQ+QUOMMCmTBVCWlK1RR29m21Kwj
	 lkwg61jsY/F/5ISBU11CQIrcvfW+hV/eDXdk6gNgx++O96Vjch+oOPnOxlR0bjdXlp
	 VBL+iF9BKBTHOvu5zrRD/iPtCw7bmytf5PqwnJrQH8V805yoJpnxjRQwt7GyudK5HA
	 v7Bpx19dzQLUg==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so6245401fa.2
        for <soc@kernel.org>; Thu, 10 Dec 2026 06:35:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7Az4+BEjYz4KnWfu1ZJqmBpMFyMdaBJzHR0C4GVAO3ENRhvL66LTRrFDmzfougFgNerk=@kernel.org
X-Gm-Message-State: AB4q+uGslzoyEQigEKTHZUmrdl9yo8+I6XknYqjKkDPcb9aCPPb3ul3n
	vQ5qD++yPrRxKutofXicb+CbXgzIUeBE3SokKVIyHGmQ/uPDpE8L0x1nIqwZDnVj04ZrDK41feS
	BxNHMKBc5xa24AK/yDquHkjC+LcvKIZ8=
X-Received: by 2002:a05:6512:6c3:b0:5c3:3a1b:68f9 with SMTP id
 2adb3069b0e04-5c3b4c266demr1518411e87.64.1796913328344; Thu, 10 Dec 2026
 06:35:28 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206214649.216303-1-enelsonmoore@gmail.com> <179667721614.252489.14671221503119127896.git-patchwork-notify@kernel.org>
In-Reply-To: <179667721614.252489.14671221503119127896.git-patchwork-notify@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:35:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLn34v-TjfQ+vrUG8CBM18x4-4WORXkEbZgERzwWVaSYpQ@mail.gmail.com>
X-Gm-Features: Aa3M54qzt1qfB9sYgr8BgwPz0ZvfVeBU9Sq8uS4Vus3TOTDxEvcx6j3pZ-fj4u4
Message-ID: <CAD++jLn34v-TjfQ+vrUG8CBM18x4-4WORXkEbZgERzwWVaSYpQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: replace GPLv2 license headers with SPDX-License-Identifier
To: patchwork-bot+linux-soc@kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>, soc@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:00=E2=80=AFPM <patchwork-bot+linux-soc@kernel.org=
> wrote:

> This patch was applied to soc/soc.git (arm/fixes)
> by Arnd Bergmann <arnd@arndb.de>:

All right then, less problems for me :D

Yours,
Linus Walleij

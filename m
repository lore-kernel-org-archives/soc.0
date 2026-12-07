Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615252;
	b=FGB6IIoIXbGxXNLbiedUXv9nFyji7buHIPfjbs9plCviJOmP4K4G3yi61ih2kGtlrmhs
	 7u2Rbk+i07uWk+CqBk5p8S34SKXmu6Dht1Q7GroiQWlymJ12LNznwnVAEM1bt0guDnXGF
	 edBrR63mSC+vP2lSQgNVG2mNtT+BPQdxqNgIKQK1HMTFJzrlew/86bKvPEn/Sz+80DpbY
	 nfM8oO2RtsOl+oIw6dHdFe1WidyXKUn5oD6/hTDkW0w25HsmU8zYNubZgyLJu02VmCQvJ
	 VvscOIAPB6/Mrk1LjiBlRJoif/o8TAa29DjqvX2iQYPhclEry5v7cjbnP0h7pPxIt0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615252;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
	b=3FdKwMPTszZVfPPBzmSP2ox7TF4Np9ZkreArAk+kNW0mb1KS7I1+m1Wtv3MMFMTaHipv
	 s7uuqD3nbG0xeFACGoQqkUXrE2fR9rQjyVoCoyKoTsaQEu+pMMwVyQ4xsxqQsDcbPVzrO
	 bjzY29HdjbJqbWTo3IphVGexWjqJbyFGv0IN7Gw4vOCXYAyGm7UzSUR2pnZOqjq6szKkZ
	 xazvvCozmLM7R5rZZhwVQs0f5a0RyxsyqnsTrqbACyeR7g+8ehWkKpqT4AQBeJ+qLxeSJ
	 S92PoqTZ29dIz7U0U7e9bl7Cg7KBpgamJurwO4Lk/9ZyFXNCtSMUXCbNJVY2YCwo3og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUUVWktk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F005606A322
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 03:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUUVWktk
Received: by smtp.kernel.org (Postfix)
	id 008701F00A11; Mon,  7 Dec 2026 03:47:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615251;
	b=FyBNeCCNLqo9N3u/e+eluJrgzX6hOPKOriyYITgZSUL+ApgYC7a6LBja1T77pDs0g0Kn
	 aiTD3p4JdLOj29/F+Vr9GXyxala4v0FmC/lN3inTRT3xtWdZibjetNTBxVach2I5r21lt
	 XXwWq0CHq1gnCez3qoPkQnhxBaEA0vmjUddLAvl1wo2uk9wX8bqOeml9Iscy/MYQ2ShS9
	 sLdvlOu9LyKLODVGanyroZVTCL15kWNSRUsDpK+wYWZBReetzGm5m2D+rWlrbuEx+eFAs
	 Vb7SrnZJSAfGT4lERxafqrVJGzapj4fuyPxzG/kQN7BEqdbmOlbbpEa16IBB7+tNm/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
	b=QY799CrOY1SUl+ywQ1Tg/BiTxZAuZt5RY4Dz0tTxKH8mHiMO9+6ImzsiudbIOFoY/WGW
	 qaQJbZQRoBRCd/zQurzu0KbMvCRMobq2WXD2BARVvNAIZj19UPU1QqRPlg8Ec/RvdAJuU
	 x05UTXdWT/z68LUWyNbxjOvcduMWu4WXp7oUrAQWRML7C+YlXwt8ZoBqe0jrlxOrARkBa
	 rQGHDJN0RYYmw3IB3P60Qo/Zdg86wr4qIeRA8Rz7He8dxzLHpJVM8Fuao2FHqsuqt/T1o
	 TMfclHo2DZCN1Xi6Gg6hr4AVeym3SUBcvAYS5pBhn8HC+eOCNLCt3ej116CyXWMCYZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUUVWktk;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECE191F00A17
	for <soc@kernel.org>; Mon,  7 Dec 2026 03:47:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUUVWktk
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org ECE191F00A17
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f048476ab9so23321895ad.0
        for <soc@kernel.org>; Sun, 06 Dec 2026 19:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615250; x=1797220050; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=LUUVWktknz2XMx7GkRxwQPCBra6kT8z8X8/xYDLjlHtBIX8yqvlT/5CtD1WmPSxy7C
         t8tfyALWs+L1+LywIQdf7i1Wr9HzT2Uy4GPl2GIdE4/b7b64QeJt8uyNQ5Z1rTPTyHG9
         buIvzzTNHy31vc/zIbuAmAafZBVXfsUsWmJ9CPnQ17NtDg7AMULhEEapMJksJ1rkjM5p
         bkI+tojEYpJgV6uhqHKfh9QgCfD+oz07LiitOEHPwkL5/h9xQFkneEw3m2/AkUiGKThD
         Izk3/tLPApTSdPpPOwQep9v3vsPs2d68X9jxz5HSKFTL3hGgY2GUwEG3nM0YhfyRhjX6
         pLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615250; x=1797220050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=aep5dAKKy/BErv7PKqwzFMH9T/kg6F6WCoNQqtjY5G2a7xTBKrg8PSwovXd6n9BZju
         j5L4Xgpux3eKV6W5oMbL0lUO3e6MFX84iFvAsHFTtRipuzgDJSUGWDwUObxsvxl+eox0
         y1q9xjYVHSJaSI9IRiv/HOH3x3/x0bIvIwL6YukXhM4X0WnmVWw6DSYnJMKUUh7Mczsy
         jT3c1h3MnCYnfw18rMBqwgQKCUsCVLjwUfBdAdMgvJNMlsf6Z2uDKGGEyOLTKhg2Rheb
         9eEgWahpjFFwt6QGHWtEfmg1znmf9lQpvydTPuy/YR9ukIR0USxDmATaAwQUZyRXTCW0
         idwQ==
X-Gm-Message-State: AB4q+uGIBnV6p/2Nu3TMryJQZkjTCzDJG3ET3fsp5XZvIRAgKW59lMsA
	6eKbl3aIFqbptmgQ+niRpeJvEBdkdx2HliXOm5JXqSGbdyo4v5Hdp0Lp
X-Gm-Gg: AZFdTZfnRtIF1UjMFHC4WO0RzX5QYbe+wjYc1XW6nBApWLfKURAKqSiJNUw1nMVJBN9
	OANxq0+tCfeIC1ZwJ7bKOl6Rt4bDTsRxwMqbprF27P4AamM4Ly2D6+WtDeD5hAgiHbeOZ7giMwE
	GhoUBAsgYL3qi+pvv/gNsAddrf7ilOtLmllBQB0W+MoMlx+LTsKG/+FAfLVFTD2c8NDYOr1Q/Z5
	2rRCHXcDh10zwn2lD7ZnTF2dGwnRyEZY8139lzBB+0UGDAHXHICXkSLFUh33eLycbMonkm2238V
	21LZvqPk/VqrxVeizCFKO7mhvSvNOlZP2dToqV329EBHHxe+SxkwRvYhY4sv5ietdSPhuRXp5aV
	jpZCwsxJagLN9glx9X0dHunkpHxlQOtpBjchMCQS3fjw+/9WT6uWejt8ufJlkeJ2/ujTGU7Ux7Q
	cq6AD39deRy6CQioxFRZhxHfYqr/sqSdeaUxbOxgOYIRGhetta9ACsSUrbj3kdraVwbSAIhjVUm
	pTL6L3ixSo2LOHhGzDl0Ymo+udpYVgogIRN7rKL1N7Bh24c65MJpNFphg9wNZNr/0BnlQFEf3mb
	NKbZYO5qNgNIsXM3tjxSY4w=
X-Received: by 2002:a17:903:2f87:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f1ba1aa4e5mr92177865ad.41.1796615250055;
        Sun, 06 Dec 2026 19:47:30 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm41950515ad.30.2026.12.06.19.47.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:47:29 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 11:47:24 +0800
Message-ID: <20261207034724.50646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207023019.29732-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com> <20261207023019.29732-1-idleassetsd@gmail.com>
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

Hi Arnd,

Following up after Ms. Zhang spoke with her management in Phytium's
Embedded Software Department today:

They confirmed that Phytium's embedded team focuses strictly on LTS
kernel releases for industrial stability, and will not be participating
in or officially endorsing mainline upstreaming for PE2204.

To keep expectations clear: this series is an independent community
effort maintained by me personally, based solely on publicly available
information, board testing, and Phytium's publicly released GPLv2
sources (with original copyright notices preserved). I will continue
driving and maintaining mainline PE2204 support independently.

Best regards,
Harry Bit

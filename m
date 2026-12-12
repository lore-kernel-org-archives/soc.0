Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059538;
	b=pnI3UyeP6mjF0NVWlpyz48+B6iK11VFaOuLUqNB80SuU8gcJDv+vnRG82BXQogpNjBmu
	 GKXPY/jjoOwOSiGlh2Xu5GmwLzpUDmLuQHMUc+CmBjf/WmkNwHfa/WENPTFPJPwhlAUQ0
	 RfMfvZ0FwdGdkTMy48XNWybueL/k4h7Lsmbd6HsGlqd5ug2EpIGij54b+5qagq0uUtxaz
	 eK6smj1YP9DcZD39rVaFjieXUQxJ6zP47WN83qdVujGMcUn9I8OPRq1YDTL/CoWSPG4qm
	 xK2w6FyoVhun5vdPsfSE9iSd07pwgYKbk0BLNslrGVMWzLNx5Yt8eoWpUKV8AmkEiww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059538;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	b=fCZ9LZCbD3lui/pHNscD1zCZc1T3FNPxYOU/d6N7H8bfEN5kiM8vmpekPWDewnFf6dGC
	 NxaUXwFVoxLdcOelQ8yIzf4v7PBevsXyX9zrPvIet6wdvhWswHwo0oqfXF9dYZ1VMr7ve
	 fyGmygVxACxSxMYAoGxwfU4sqNXvqEWXMPBSljgcfubpuXS34jIRZAjxUH3MHiVuLV1MQ
	 iwonFOiOFxF1XCv84WdYkk884N3ioaqrzwBzvZB3zOzHXcbpUzbYfIYEQJTw++ijv65By
	 ngWp5IaLEg07tY3IOmJxqO3ra1JJj+52Is5V6yE6proy0NFVCkGtuVLEALu6gLFzo2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF06606A31A
	for <soc@lists.linux.dev>; Sat, 12 Dec 2026 07:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797059535;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	h=Subject:From:To:Cc:Date;
	b=UZVhb8WfO4VgE3WSo79brZwXgJQJqk/lz/JVjdAceJEY6VxUP/dJclsWKQdmMI70i
	 bH9ZLcLUFAYu+8ejK/0TGooHBfVqy/cjmL+e4horwduxAerg2+wWVixm8cKp+6Nj5f
	 GBkX45diLzyKJWeVVLR8trKiCAXQMn/2RsAatmnXUfp8YC7pk4xLCf73ZHtUaAPEFy
	 /3avkBasM68v3vINYVswuBequsAqwyZuyxexG9tLGzU1dS8//hk2/pk+BPLbjUZPnA
	 Vz8ubEq2OkEGAgcCEoXv8Gl/yQu+bTeWaU7JQRxpH7/ijyUFCu21K3X8ljmBu3Mkp7
	 75qr7VKZVbHFw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B2C0160866;
	Sat, 12 Dec 2026 15:12:13 +0800 (AWST)
Message-ID: <ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: Update MAINTAINERS for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:42:12 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hello SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-maintainers-0

for you to fetch changes up to 1c1c86e60e6e9fee39cac99f302e5b3f113ef6d3:

  MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED (2026-11-11 12:24=
:47 +1030)

----------------------------------------------------------------
aspeed: Update MAINTAINERS for v7.5

Add Tan Siewert as a reviewer for ASPEED patches.

----------------------------------------------------------------
Tan Siewert (1):
      MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782886;
	b=k4lFD4+DPIHEE8yEYghjx7gqjUiMHTLUeSf+noOggavgQMMaIAWnfR6qkSzdXbmd5iJW
	 wNocU2CdnHeWwqYpLzVGTUKcsg00Jf6S5PgZtiu9/FolFVJAu9OVvrEpiOMiJuHnECkFG
	 suG+4bWVHrLzXAvb6bbjl6IUzA4w6EK5KN+tH/ihwVzVip+A83An8zhS2rdjbWkir6mR1
	 TSl6a2r0P2BTQpjD0ueggQB2t0DJ37YVsv7vCLHX8arKEsbMRbCe6ZRlLC261pnhz8/Uq
	 MmAmcoTe1apy2O8VdxLOUZxkK3fea+lsx4ULMj3qX8nDyw28XdiJL+dbqR5CP/0TS3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782886;
	h=Received:Delivered-To:Received:DMARC-Filter:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=0CpIZsV9rrd7vzMx9HQm6YHQV1QGKtw5T5oFzqnTFAc=;
	b=5WJCpEZW1p6AOn5/EQAkLfDQh9NswkDR3fdQqBE7uN+f8ByBBJa66RZc14v9yRVn2CoU
	 6iwxGymsxM4eHVd7uwRES2dzgYqhxQQ7pjcSAEYg+OvsnnSDxQCZJNGvp0WQPiPAaXXPn
	 JY5Az/Yh+D7s6KpV+TwHTp5njNYORVW///mIfwODE6nwFkBDTXPFucSXBhfpOAYkKAag4
	 X7CBavlBst1REbyjMzr/teqtK1D3Af2nqHY5rPJVqnlrwbtS3tqWrzJPWLzSVwy/0QIEC
	 KEVlOAf+GJZcYr5til+T6hn4FXpMjeVkJdaKTaXZj4hhW94AO0hxwmO8shqaFgUKZkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDFB606A31D
	for <soc@lists.linux.dev>; Wed,  9 Dec 2026 02:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5
Received: by smtp.kernel.org (Postfix)
	id 63B271F00936; Wed,  9 Dec 2026 02:21:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796782886;
	b=LMG/fu1TUFtUyrNfkzTEMb41gMtSIfmGQNCn/HqKcadJVbgIYZmkOBMOAr51LQq8RZ6m
	 5IGpcDMUdJmxACVl2UarQd/nspfyukBlG9JkLN4u4Y6eQy0KFc0ZY//yRPiHzJMHz5ZWP
	 jxL9N6FWzILNQGo1qfEppxXh7OUUl4Wi2zUN05m9jvo2EQU+zb6lfTI/i4Ary1iaiXnSB
	 +Bd3f1zitFziAObGj3wlVsyeLPDARYDSD0zyQyof/cQCp9xKUxLtU3WPxuan0GYr3jTUP
	 ClcXl+qrKOZbgcL1sDadDLz+fFmMfN8fmmwsasmF6jTOyZBUSzpQ1Jfy9r9GnYd7BJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782886;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0CpIZsV9rrd7vzMx9HQm6YHQV1QGKtw5T5oFzqnTFAc=;
	b=sTkkj01DOZos+tQ87u9ARcpR8SkYLf47ju/KJvBqYYJf97LjsFEkqpEKvJQHMO+rOOnM
	 U0Z5S0m31wAOM45ZuQQIstIn4auPc9ZA9nUEZCQ1fpxlaMy8eYPxQe9BFl9NVyIRLXqem
	 EcWJo4a2B2gcF1F9iQ8XrsdnHfU9uNwF1Oj/PJJ/yPW0Cy2B25JWT17/yawgoijnP6tBT
	 WTmY0aU9webpMIEYjRI34NsB+rBPWb3xkpqpm5IgkVjFqg1NdKXdBehnb6aFfiH/nMrKe
	 GE5jCgKiM7OIhHx3QoXq5GJdLcCckP5YWlzVqGu56YdkZ5YN+GLimIkGBcORg5MYz0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5;
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87C351F0092B
	for <soc@kernel.org>; Wed,  9 Dec 2026 02:21:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K6bGRGP5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 87C351F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: soc@kernel.org
DKIM-Signature: a=rsa-sha256; bh=teUAbOUHCXU8pI67f5Cp8Q72+rKVFFTXA4w+7SQS4x4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782883; v=1; x=1797387683;
 b=K6bGRGP5Y2NcoC9GXHOV4LEIhqgbbGKl8omiLJiORPcrlhmyNS/q9XohZ28MMtpDEILLzU1w
 gmzVVMcbrheA4CT8nDH/eenWMy5WuDAX4oCnWD62pk6PftDxjepScVu7g3ykjW4u0qzGKMCiwJC
 KFHiFY4fDVJBpN62xEIn6xJw=
X-Envelope-To: soc@kernel.org
Received: by smtp.migadu.com with ESMTPS id 1d3db24e48ec3e68;
	Wed, 09 Dec 2026 02:21:23 +0000
X-Mizu-Trace-ID: 1d3db24e48ec3e68
X-Migadu-Flow: FLOW_OUT
Message-ID: <eef5147c-f5e0-4337-aa16-b5a5f58e6e48@linux.dev>
Date: Wed, 9 Dec 2026 10:21:18 +0800
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>
Cc: Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 linux-riscv <linux-riscv@lists.infradead.org>, Han Gao <gaohan@iscas.ac.cn>,
 Hiago De Franco <hfranco@baylibre.com>,
 "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
From: Chen Wang <chen.wang@linux.dev>
Subject: [GIT PULL] RISC-V Sophgo Devicetrees for v7.5
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hey Arnd,

Please pull this dt changes for RISC-V/Sophgo.

Thanks,

Chen

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://github.com/sophgo/linux.git tags/riscv-sophgo-dt-for-v7.5

for you to fetch changes up to 3280c59d9c37d27f7fe0b327f1d54c9b932dc0c3:

   riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay 
(2026-12-07 09:10:59 +0800)

----------------------------------------------------------------
RISC-V Devicetrees for v7.5

Sophgo:

For CV18xx serials:
- Reuse the Ethernet overlay from the Duo 256M for
   the Duo.

For SG2042:
- Enable the RTC on SG2042 EVB v1/v2.

For SG2044:
- For SRD3-10 board, increase reset-deassert-us
   to 50 ms so that the PHY is ready before its
   registers are accessed.

Signed-off-by: Chen Wang <chen.wang@linux.dev>

----------------------------------------------------------------
Han Gao (3):
       riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
       riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
       riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay

Hiago De Franco (2):
       riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
       riscv: dts: sophgo: add Milk-V Duo ethernet DTB

  arch/riscv/boot/dts/sophgo/Makefile                 |  6 ++++--
  ...g2002-milkv-duo256m-eth.dtso => cv18xx-eth.dtso} |  3 ++-
  arch/riscv/boot/dts/sophgo/sg2042-evb-v1.dts        | 21 
+++++++++++++++++++++
  arch/riscv/boot/dts/sophgo/sg2042-evb-v2.dts        | 21 
+++++++++++++++++++++
  .../riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts |  2 +-
  5 files changed, 49 insertions(+), 4 deletions(-)
  rename arch/riscv/boot/dts/sophgo/{sg2002-milkv-duo256m-eth.dtso => 
cv18xx-eth.dtso} (66%)


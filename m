Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917741;
	b=435CmcJ5U+dpj146u5/+YkuL/OTYgChlkMAHc0Q6oaA8PUfkfc4O/HSM7AWfG+5k2Ogc
	 hny1IUhZ/CbucSEF6kY9C5PAHnZtzE/+s7UIKlhXROVEh4jvLBi9jgSpX8AQVIkWeeW3G
	 F+IEr5EVv/FI7rLUajXI4+oh7WdpG1130GbGy4zVz6qPeTwIVRVu7pfhuoloUoBzLyoFc
	 X2Lysser2doHNpf2XWVyj5eQakWvY49BVcWUcq6RYC6UyDLjocsJJh0UKDv7jHwxs8o4M
	 yz7Sj9mDS0nXTAhYKn9ArQbXe9a02hCG9nd3Cn16eicuyhzfT2EpT5zOjZBHqcwBdBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917741;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=tgyNEtU/3gGygivIY0NpOXK60uOisqccmMLDBIcusX8=;
	b=tOwxUQG7W4k+xUyuSb1g6i6n53qiBy7Jm9ffPGE/8McID8c+IW2j5fFbegyyBY0YXoev
	 8WhdGcjGvFY/oiq1fCIIpKKL2KM4QR8EFMFSyHNeLfQIXaUXBYdIC8+ygjibikIb6+HnH
	 qEAr/iHIQ+dbymCi+6V1K3SJhXvmg4x3DmzxLuVGB3uVJJvcxKydYIFrD+0cZdPF9Xl6M
	 6kDagxktdzko7mz2g3B8iU/mooRWruZZaCj6Us8Ysbb3+EUZqTerzJT/Mx4p8A8WYEMnt
	 3UWUimLI98tuT6INbNiGPLuPbHC0J3ovk5hQNkUbMJbn2ovK2FHcUGOMa46AsYIr33g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="wSvNyi/4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200D9606A684
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wSvNyi/4
Received: by smtp.kernel.org (Postfix)
	id 0F6481F00A07; Thu, 10 Dec 2026 15:49:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796917741;
	b=skO6HIkmwy5xgOp5MHIYpWC+EO+7asjlOHn+C/4lhDcLSTkl3mCVtwu5GIA3h6/R0U5E
	 BA8gY+kOkVf+yGVwamGHjhXmxvPlpUop6X31wM0XTP2+X3/tQB6ki085XP8pgsO8ak/kU
	 pP8nh577VrlxdBBturYdsW21yhJocx7smoZaRgDyga/Ukt0V60eLLGkuyWSX+wo/HSilf
	 sAovEAjIvH6eX1HmFVI9wSiYDDbxQEPe5BYsXDHX3nNux7zPQAmYqK60DMrWO9KpoQTr3
	 M8Po9bFMAtIAMuPQdSHSYW5DYIT0X1WtZu5QQFWcEWOpI+KQAimKYGPNB4GE6t+dy7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917741;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=tgyNEtU/3gGygivIY0NpOXK60uOisqccmMLDBIcusX8=;
	b=r7UY5JrnAmFp8CmeJ5JhMQFpo2MI2oymz0n6puQivJZD6JonilyGuyG3O/z84b4wBoj6
	 AxR+ndiGPJNx/UnEbwrg671xRAxO3I3uMeASIp0FJ/7B7DBp56Uor23vZA3nUpprWWdfK
	 inCmFyZeRhOK6WZZJM3uwnnLMf/Xz5Km+/Mga/nRKU46Pc6DtJrRJ0gu9cwYecqnruYLD
	 TGviFDKFy5rIGfTehZKvuDwQB3zTR1PIrrJIhaWVD0SWhZ9WUDnbbUzTKOH/WK89J4gIp
	 2MD1pPsnuqRir9Ja1TajZ4ubz3FmxI+DHqzDn12YdZIe4G7KUPHMe9GD1ST49rpWzpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="wSvNyi/4";
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64AD71F00A06;
	Thu, 10 Dec 2026 15:49:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wSvNyi/4
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 64AD71F00A06
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=sntech.de
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=tgyNEtU/3gGygivIY0NpOXK60uOisqccmMLDBIcusX8=; b=wSvNyi/4pby/esfwX3WAZQNOcD
	WDkcpTnZW0QRRj4vxiOzNC2/eDK+JPQ4d/4wvNqiDcatihyYDroSFMKG7E4svRYBT7kg5ti+vJbTT
	8Yuzx+f/KfXDsrIbpCr6OfkJF9lGLGwNe/rmvE7yM8llpqVmo27iQrEVzPhEYEjaqnZLAsKZlVI3O
	G6ULM0g9tdf86og+IP1yqEIwZSVzt6cBeHrqVRe/ijVDiUBwzn3fPW9ay4ZvN3SXgtV0iIp2NttV8
	KIwKgX6LuAnvwWVmyxF4mxEhqaNrCZjBTQjUdVQEAebJh0KcaB1eV2sd7HTrNjs1fJASRIEm1SaNX
	FLcniVQQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip 32bit arch changes for 7.5
Date: Thu, 10 Dec 2026 16:48:57 +0100
Message-ID: <Ax_m1MJmSoi2YC0mVH7iUA@sntech.de>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi soc maintainers,

please find below a collection one change for the Rockchip 32bit
architecture code, that makes the SMP bringup nicer, while also solving
an issue newer u-boots caused.

Please pull.

Thanks
Heiko

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-soc32-1

for you to fetch changes up to 4e0ee307117af04d6ef7e36cf0b36ff7252e016a:

  ARM: rockchip: enable secondary rk3066a/rk3188 CPUs via the bootrom (2026-11-04 12:58:07 +0100)

----------------------------------------------------------------
The really old Rockchip SoCs used an SRAM trampoline for SMP bringup
with the core-entrypoint mapped to that sram, while the newer ones used
a function of the bootrom itself for this.

The bootrom of the old SoCs actually can also support that core bringup
so there is actually no need for having our own trampoline code.

As the issue came to light due to a u-boot change, the remap-setting
being set from the kernel creates the same playing field for all
bootloader versions.

U-Boots from 2017 as well as 2026 can still bring up all cores on
RK3066 and RK3188 just fine, and we got rid of a bit of code too
while the smp bringup stays fully backwards compatible.

----------------------------------------------------------------
Johan Jonker (1):
      ARM: rockchip: enable secondary rk3066a/rk3188 CPUs via the bootrom

 arch/arm/mach-rockchip/Makefile   |   2 +-
 arch/arm/mach-rockchip/core.h     |  10 ----
 arch/arm/mach-rockchip/headsmp.S  |  16 ------
 arch/arm/mach-rockchip/platsmp.c  | 105 +++++++++++++++-----------------------
 arch/arm/mach-rockchip/rockchip.c |   1 -
 5 files changed, 42 insertions(+), 92 deletions(-)
 delete mode 100644 arch/arm/mach-rockchip/core.h
 delete mode 100644 arch/arm/mach-rockchip/headsmp.S




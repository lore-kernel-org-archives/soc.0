Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001292;
	b=Rg1mJGW7+BvrPlwQJU1sBYakPu3cE++6B6KbE4piq9IpBcKqm4QqoTSZQZeUeu4zYG6C
	 RZAKDgXXX0n1wil2mjcYeInu3npXbR2D+9juRfFNATd/Xc4WP/zsxQW22WKT8VemN8HzB
	 RnBH1nS1qZeVp4LTzJmIoF8bwrJ4hPzc5TU+rZkkfv8/EdcOM7vha5VXGG94L6fWf2nZL
	 WJ0EB9J7CIhCouqiRTcWJH2U2em1UXng7tlckCYL2D5wKwD3VXqPRG2/LU/7wobyfN7SX
	 kNx+KqpZRi9eXuqgWIls0LUG+O3SqKde2Yt/UFkmTjK4cU3uJ6KXybqodB+nXJ3JF8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001292;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KrMiER1DsInXlSBXaPrpz2/7DsBrpzC36sWh4skda+M=;
	b=GeGPni/APNJcGoPwmjUF0seFHeVLRfLMjB8JPgZpkOhUrZfvnAvE3WYre2jCWa6LZKv9
	 jud9PqrvNZB00vfc93tKU37VWMV8b8aEptdsGB0AA4FIpDH5xNL1j6HV2htUph1qajpQC
	 5Gz4NYWO/geMb+BiUATlTLiLOXa+IjORFhnQ2Y2VV5H4Z8FGyMs8/y8mlqkYNDz17pMWj
	 BFWvdGtXJ6HpuLjJKFUwHdR+WEX12WZyFtbGZgBBpWPNejE4S+dDp9SsLi0HU29SMq5Vj
	 DPXiCZLZuuHDQyObqcNd/u3ehodJWjS7i5InX6roVKTcm2/cSBeY9DtRBlrnUI0UGKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=htecgroup.com;
	spf=pass smtp.mailfrom=htecgroup.com;
	dkim=pass header.d=htecgroup.com header.i=@htecgroup.com header.a=rsa-sha256 header.s=selector1 header.b=mQT94cA2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.121
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022121.outbound.protection.outlook.com [52.101.66.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265E1606A31A
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 15:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=htecgroup.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=htecgroup.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=htecgroup.com header.i=@htecgroup.com header.a=rsa-sha256 header.s=selector1 header.b=mQT94cA2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FlLIrKNFQx/jcvItvaK0fGVHHZzSWEOlreuqsR4/DaLo7nb4IQc8y8nVILDuqvmH68IkWrFWwfpIs9w9gG346jeb6C2EQ8pYJHaA9Y+2/3EyTiNxt/i7q9sNDAyOMfK8T3qiYWgQ40VF/bmyMD6rViQrtS9hHCfnPK77GtBZpqqaYJzx+GokxMzwK1JpNidUn29PZF4YYHT5rMs/X5re7TzY3OsugTzPpFiAgW25wfQW9gRklTfhXHZkqVVJjsfcpDQ45uYqVnSbkeWFeHTyR5DdjozVQx7WGji5HC+NXiR/wTAutoQH6d9FtBAsAZSBzC7nq2niw9ONvrDAKopAYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KrMiER1DsInXlSBXaPrpz2/7DsBrpzC36sWh4skda+M=;
 b=uasTnKH14kcgbhft8wVoKzko9CC/41Q+hHXrd2NzCCpq+YnC2e+13IpbDrZbevUHk11Ls7W5X9RsYDBsBxOmIAYe5CW84xMztq22BHV39GWabsk/SMWBbbcjgCL/sNWUiFDwv3k+L71xFebFBUi5BcLeZ4abZDOB3RCr4f/txWRmbmbEMN/MrQCcNv9K0uIzOC7GBQSp0vfcByJut7RXv+gjWJP4A4I45+ODTcg7+zIOpUo74Tr2kLRDPtKBhdwBhotkGEcKrDaIcEzWtZSXx++X+i3sEEmvZ6z+bAi6BRen0dIYooOXeQIH+k5G79Hj+Hov3QVdSZOEfkwr2XmRBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=htecgroup.com; dmarc=pass action=none
 header.from=htecgroup.com; dkim=pass header.d=htecgroup.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=htecgroup.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KrMiER1DsInXlSBXaPrpz2/7DsBrpzC36sWh4skda+M=;
 b=mQT94cA2c0KuRRs0Cz5mFBz7FldCsJ5mSDfuXB8WWxvBvBsATpu5kL5LysIg5xCHhxs7m76g6WBWb0ifm31DYNDV2H9T7I8+rFj8/wYeB6xEa0moHhxoO78skyP9n3282jre3PwXk/xgJNBocRYC3vktMz4j5WxtAptzZuwsfUWr3lDkTZT+HWYWnSGccCt4QC0wEfdHm0209lqz7IIqeR/VR/3x8cYnF7bTAb/lWaY+JvUxZSQNcVIoJGRMKtbUDS/sNtKxeVbLn8LauX5n1/LL2PsL7YEueRx45dC9lH5wBi7Ft6ee7qWrxJGfzBxCxL2y9erGLzIFvMrMu4Hxbw==
Received: from MMZPR09MB547520.eurprd09.prod.outlook.com
 (2603:10a6:190:56::10) by PA2PR09MB7730.eurprd09.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 15:01:25 +0000
Received: from MMZPR09MB547520.eurprd09.prod.outlook.com
 ([fe80::5b5:f191:1ccc:f9ee]) by MMZPR09MB547520.eurprd09.prod.outlook.com
 ([fe80::5b5:f191:1ccc:f9ee%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 15:01:25 +0000
From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
To: "soc@lists.linux.dev" <soc@lists.linux.dev>, Arnd Bergmann <arnd@arndb.de>
CC: Conor Dooley <conor@kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>
Subject: [GIT PULL] RISC-V MIPS devicetree for v7.5
Thread-Topic: [GIT PULL] RISC-V MIPS devicetree for v7.5
Thread-Index: AQHdiYB9Vg/1SzEA6ky/o8eEH3m8CQ==
Date: Fri, 11 Dec 2026 15:01:25 +0000
Message-ID: <20261211150110.4035296-1-aleksa.paunovic@htecgroup.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=htecgroup.com;
x-ms-traffictypediagnostic: MMZPR09MB547520:EE_|PA2PR09MB7730:EE_
x-ms-publictraffictype: Email
client-request-id: eb8922da-50af-4c32-871e-178a7f541db9
request-id: 2b086a74-3d99-4ccb-ded7-08df5797a046
x-ms-office365-filtering-correlation-id: 2b086a74-3d99-4ccb-ded7-08df5797a046
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|10067099003|38070700021|56012099006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|261009221227099003|11063799006;
x-microsoft-antispam-message-info:
 EmTCQqhkaff/VUUFfrOubJuVAPHakIBwwLzD5hhEETQGYtw3eOmiYYdyXBODF9XsXWOME0wh2fbBFnHUBsRu7CMJ5rvZQUfJq/7PI/8dSpkpGfqyigZJO3g7LIyO353Ppel9h5ScGUUBTwOruGdgpjAFJk11FYEPOOvV9osJ/A5EXT4zXMmH7ZSrSMOgMCYQxHsOCd1Gx22KQ/6NJnT6DNOOlLEsMRjgIMdb6egPKTq3iJAsBq6VQKzTzL2usPuoVHVJovtWX8StboA+iZ6UNzcqzhBOBvyZPVFWIJe58rrcAhag/MUGyjIfSJVeSQt8VWMm0YaGMDzZF38VFqBnNmI6kFyAq6gYcMEDT/KWm64KyvRCKaf6jQEKwrFbSr40wuFdV1FhlgX1O5OupBShxFmnGkG4PqqW1AWCz1lrd8Fif4btbAvzN1mWnW5euV8jF8GypnSo/bpMmupaV+harYHDNh27CT5+mSlSJUClc758Yn9D05+PE8Bgsp9Wmx2a2qNWZM0g3ta5aXMpnJyrsGOhOPpPGL84YK5uYxLcbtdWuypUbhc5ZhE/fbo/+hnM6NSRe6TVLhwQ8OSvl89gtznmuvlVQVzOnTmT2+YgqCrRCIlRC9Bhak0HPK4t0zxdFPsLPvsDwxCyEkSqQ1SLMAdUrG98y5qb2IdEEvSQVpM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(10067099003)(38070700021)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+ocpb8D4u9xDJxy86jIp+R+iT0JOmOiaBoPENXsfqz2cw312mgi29nNDcX?=
 =?iso-8859-1?Q?BVnz04cqb3zzy0RdVVbBAl57+27FmKec3uLJryj7X+jcqPyIyqip22/PMa?=
 =?iso-8859-1?Q?WBGnXxPJGb05ADW1F4RjvBbnSdq7Z1oJ+0TpoeeHjAxkRz5CHvqVmggdPF?=
 =?iso-8859-1?Q?zKyfmQjHIIMqROZSxj613myC565rxdCDUINV/y+Yg5bhtWL2D08ftmTYhj?=
 =?iso-8859-1?Q?dkATPexss99HxFa0eQiJNCV2RnOLou9cePxA1eXIJm+XpS10xPbwmR9wTL?=
 =?iso-8859-1?Q?hyL9DCC21UNC1kkHunBfhZeiAePBd37Kd8yOmETanPPU05zsbFmVnhlx7x?=
 =?iso-8859-1?Q?YWbjBEC4IMBnWEetH4/QUkyxd06D5grdICq20TG8gcL6uGPGX8LcKd7Auu?=
 =?iso-8859-1?Q?v4AyYjLWTFcw1bgKYc319zYY4/9w1BEOFS/+GC5LtycejFs0xGcS4C0hCh?=
 =?iso-8859-1?Q?W7Tqznd/RIpJdYdTYDZnvD6qMo4TF22nXkRbOuq+HdZ/6pVAN37Bu4kJqO?=
 =?iso-8859-1?Q?1lurgMsY6Jtge9D6PiZq3CHJrYHxFAwlj7QYoqlEOkR7qiNSxrW9FSO6J+?=
 =?iso-8859-1?Q?uvfs8oxxapvBPrlYFWMDA5ITzK5/ZOD/8ylSi3/3D0tfC55WT3qrAoKOs/?=
 =?iso-8859-1?Q?5j2QlXPM9MEKIJz2H2LuV7NghHYzOTlhR4GpCpEhe5wJMLz80QjQczc+dp?=
 =?iso-8859-1?Q?evFcuKTcPsLly9Ryjzo+GeF0xCa2ZEzg7OdpDvMvFCnhyCT875D9LV37aD?=
 =?iso-8859-1?Q?E54obM9kj1Kn0q+ciXp8FUOwGg8G+/mOWtxeXOf3Bycel8GPY3/YejxWJK?=
 =?iso-8859-1?Q?rloBzPcmTDl5ju6l8LQsnsTI5qr79mEgjF5MbbCB7Ez+R9p46Kdn4dRWxu?=
 =?iso-8859-1?Q?Azweh7vHm6ITB8/pQwrZ0UXk8GfFaBDUL4w6DIZcP0dLZj6tkKnuop7pRr?=
 =?iso-8859-1?Q?sksk96MdNXeHetQ/jJK/9lvQLWC4mI06m+rMI4IjazGaQCHjpl/lVZMrMe?=
 =?iso-8859-1?Q?dQ8SEnbjaxaN6oEheIrAAvHDOKoObpE8UBgQ133qrJiPYjDJsBH8OV9U/V?=
 =?iso-8859-1?Q?lrTW1O/R9/krvin3u6S62of1gRw0RHBHohsrUjsJasCokT5JGKe75vFkNM?=
 =?iso-8859-1?Q?oGpDp6zATcsMuSVqJFEjLuAsylecTSXmjOsrKscZOam42fv72BspUkVviX?=
 =?iso-8859-1?Q?UxM+3ju6sJ/JYO8veWURUkhRZKZgFAYbEfJrxTMIDC8u6hAL3U47fXfv5T?=
 =?iso-8859-1?Q?T9ktyYX6euZjuJxQE7n7ehq53eKS+Zirowf4ZlMls8C7Yxp85+qvvSHRM/?=
 =?iso-8859-1?Q?QiXyQ157ojHlpeh+XzErrpTc9KG1Zh4ZmJXVcEqEHS//xlVDSRN9+kpyeQ?=
 =?iso-8859-1?Q?WvNEuxjKwaHQllpeROGEeiCvQ0HWN8iqs3p2lmQgIrBRoINDi9rUes3hvy?=
 =?iso-8859-1?Q?NsOmqwEonwmvUs5zwO6ZCQyywOeBFcgeaZszXICZEqAV7ydZO1aN0NFLEE?=
 =?iso-8859-1?Q?RSnzxjP4kfxOqiZH/kbMCIGRbac0PMS0Ym+Wc7pf760cbAwBVXQHXTJCFI?=
 =?iso-8859-1?Q?Quxt5xDf/B/WCv9ewCtKTQaGh5OtCGbIBgK0skFJnKg/Q8QrioZvEwFnZC?=
 =?iso-8859-1?Q?ohSSG787Zvxsj3lOeQcH+ptuZodEnXDiragHFCE6JG8otKp1VJAflkuxlH?=
 =?iso-8859-1?Q?mYwLn5TG3gKSqU2rC69lAboUrbtjwOirUoXctqlDDb90hWTvzZRSK/7Qkk?=
 =?iso-8859-1?Q?kru0spr0Ntn1M/FujTihE3dBsnL+tPkzPsEOB6wB0yy3cUeuYm0LE7egK5?=
 =?iso-8859-1?Q?xgzs5NCKSMPqQL+gcTCJvTBI4A00hpDKg7UZjWaJPhCHV8fyBke+?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: htecgroup.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MMZPR09MB547520.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b086a74-3d99-4ccb-ded7-08df5797a046
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 15:01:25.0406
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9f85665b-7efd-4776-9dfe-b6bfda2565ee
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: r0f1tNftDwsEY0jHdMdrgpOzSHZoJ2oeLeN0VRytj7IRq7mYXQH+vm7irS77yRdiAGLVjcQUcg8cLB8nOYaSy5ChBl1TKUX9qvB3gwvXPks=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR09MB7730

Hi Arnd,

Please pull these changes which add support for MIPS P8700 on
the Boston board. All changes come from [1], which I posted.
The binding patches were acked by Conor and I tested the series on the
Boston board configured with a P8700 bitfile. In addition to the P8700
dts and binding changes, a MAINTAINERS entry is added as well.

Links:
[1] https://lore.kernel.org/linux-riscv/20261202-p8700-dts-v5-0-9d8829ef484=
1@htecgroup.com/

Thanks,
Aleksa

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/aleksapaunovic-htec/linux.git tags/riscv-mips-dt-for-v=
7.5

for you to fetch changes up to 4cf7b5c60435489b4123631381633913711159d4:

  riscv: defconfig: Enable MIPS SoCs (2026-12-11 12:17:57 +0100)

----------------------------------------------------------------
RISC-V MIPS devicetree for v7.5

Add initial support for the MIPS P8700 on the MIPS Boston FPGA board,
configured with a single-core P8700 bitfile.
Add bindings for the P8700 CPU, the P8700 APLIC, ACLINT MSWI and MTIMER,
and the Boston board.
Add the P8700 SoC dtsi and the Boston board dts. Add a MAINTAINERS entry.
Enable ARCH_MIPS in the RISC-V defconfig.

Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

----------------------------------------------------------------
Aleksa Paunovic (8):
      dt-bindings: riscv: cpus: add mips,p8700
      dt-bindings: riscv: Add MIPS Boston board compatible
      dt-bindings: interrupt-controller: Add MIPS P8700 APLIC
      dt-bindings: interrupt-controller: Add MIPS P8700 ACLINT MSWI
      dt-bindings: timer: Add MIPS P8700 ACLINT MTIMER
      riscv: dts: mips: Initial support for the P8700 Boston board
      MAINTAINERS: Add entry for MIPS RISC-V SoC support
      riscv: defconfig: Enable MIPS SoCs

 .../bindings/interrupt-controller/riscv,aplic.yaml |   1 +
 .../thead,c900-aclint-mswi.yaml                    |  11 ++
 Documentation/devicetree/bindings/riscv/cpus.yaml  |   1 +
 Documentation/devicetree/bindings/riscv/mips.yaml  |  33 +++++
 .../bindings/timer/thead,c900-aclint-mtimer.yaml   |  39 ++++++
 MAINTAINERS                                        |   8 ++
 arch/riscv/Kconfig.socs                            |   6 +
 arch/riscv/boot/dts/Makefile                       |   1 +
 arch/riscv/boot/dts/mips/Makefile                  |   2 +
 arch/riscv/boot/dts/mips/p8700-boston.dts          | 141 +++++++++++++++++=
++++
 arch/riscv/boot/dts/mips/p8700.dtsi                |  82 ++++++++++++
 arch/riscv/configs/defconfig                       |   1 +
 12 files changed, 326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/riscv/mips.yaml
 create mode 100644 arch/riscv/boot/dts/mips/Makefile
 create mode 100644 arch/riscv/boot/dts/mips/p8700-boston.dts
 create mode 100644 arch/riscv/boot/dts/mips/p8700.dtsi=

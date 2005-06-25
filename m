Subject: Re: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42BDD74B.8050309@s5r6.in-berlin.de>
References: <42BDD410.2020304@s5r6.in-berlin.de>
	 <42BDD74B.8050309@s5r6.in-berlin.de>
Message-Id: <1119753650.12949.98.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 19:50:09 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sun, 2005-06-26 at 00:14 +0200, Stefan Richter wrote:
> I wrote:
> > So only 3 out of 13 devices make use of the generation field. All of
> > these happen to be OHCI host adapter cards. The rest of the devices,
> > featuring GEN(0), are assorted SBP-2 devices. Very sad.
> 
> Could somebody check what IIDC or AV/C devices typically put into their 
> bus options?

Here is one of each class; I have 3 additional AV/C devices and another
IIDC device I could attach.

AV/C: Data Video Technologies Co., Ltd.
IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(1) LSPD(1) MAX_REC(16)
MAX_ROM(0) CYC_CLK_ACC(100)

IIDC: IEEE REGISTRATION AUTHORITY
IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(0) LSPD(0) MAX_REC(32)
MAX_ROM(0) CYC_CLK_ACC(255)

OHCI: XEROX CORPORATION
IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3) LSPD(2) MAX_REC(2048)
MAX_ROM(2) CYC_CLK_ACC(100)






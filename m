Message-ID: <410E2F5C.6080109@gmx.ch>
From: =?ISO-8859-15?Q?David_M=FCller?= <dave.mueller@gmx.ch>
MIME-Version: 1.0
Subject: Little question about PhyUpperBound
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  2 05:12:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello

I'm wondering what is/was the intention behind the write to the
"PhyUpperBound" register around line 2509 in "ohci1394.c"?

It is defined to be optional in the "1394 OHCI Specification".

Does it do anything useful?


Dave




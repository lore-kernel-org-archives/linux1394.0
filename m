Message-ID: <40581865.7010702@cs.hongik.ac.kr>
From: =?EUC-KR?B?wbbAssGm?= <yjcho@cs.hongik.ac.kr>
MIME-Version: 1.0
Subject: 1394b...bandwidth...
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 01:21:17 2004
Content-Type: text/plain; charset=euc-kr
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm a stduent that wants to implement some drivers using Firewire...
I did some experiments...ago..

1394b & 1394a
1. kernel : 2.4.22-1.2115.nptl
2. distribution : Fedora Core 1
3. CPU : AMD Athlon XP 1800+ (single)
4. Board : TYAN S2466N-4M (Tiger MPX)
5. Hard : Samsung 80GB 7200rpm
6. case : xio icecube 800 plus combo
7. 1394b card : XIO PCI 800 IEEE-1394 (64bit)
result
1. 1394b seq read
128MB : 2,343,005 microsecond
64MB : 1,158,574 microsecond
2. 1394a seq read
128MB : 5,454,711 microsecond
64MB : 2,735,992 microsecond

That is not real 800Mbps...
I think there is a bottleneck....in test...
but i can't guess it...
disk, pci bus, sbp2, case or
my test is incorrect? etc...

where? please give me a hint...

ps> sorry my poor English, again.. :-)




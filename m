Message-ID: <B24387D33D980A478A2BE113479D3D4644D3C4@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: RE: IEEE 1394b support for Linux?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 27 23:50:07 2006
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

>Martin Drab wrote:
>> is there any support for the IEEE 1394b in Linux? (either in-kernel or 
>> at least out-of-kernel)
>
>Linux 2.4 and 2.6 support 1394b at S800B. There is no support for 
>S100B...S400B yet.

I did some testing with multiple IEEE1394b cards with S400 asynchronous
transfer. 
I couldn't find any issue regarding this. Unfortuantely, I couldn't test
S400B 
transfers. IMHO there is not that much different for S400B but the internal
PHY 
interface. The actual bus representation should be the same. 

best regards
Matthias




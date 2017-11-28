From: Rhett <rhett@netware.no>
Subject: Application using libraw1394
Message-ID: <e36a1c09-cee4-d0ac-da53-47c6f448553f@netware.no>
Date: Tue, 28 Nov 2017 13:53:47 +0100
MIME-Version: 1.0
Content-Language: nb
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I hope this is the correct place to address this issue.


I am making an application to use my Nikon LS-9000 ED
scanner under Linux. I discovered that Linux SANE does
not support this scanner, and anyway I wanted to design
an application that resembles Nikon Scan 4.03.

Nikon LS-9000 ED uses the Firewire protocol for fast transfer
of scanned images.

I made a post on Stackoverflow but got no answers.

https://stackoverflow.com/questions/47421031/memory-access-with-libraw1394


This issue is this:


I seem only able to read and write to a limited number of
registers (memory offsets) in the 48-bit Firewire address
space.

The most important register I am not able to read or write
is the MANAGEMENT_AGENT register located at offset
0x30000.

What do I have to do to be able to read/write at this offset?


I presume libraw1394 controls what memory offsets to
read/write for security reasons.

I presume kernel module firewire_sbp2 is able to read/
write (it can make a login).

To me it seems you can not use the functions in
firewire_sbp2 via libraw1394. Is this correct?


Thank you for any help and information on the issue.



Rhett T. Richwell











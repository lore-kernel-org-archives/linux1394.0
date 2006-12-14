Message-ID: <4581D960.4000504@ampex.com>
Date: Thu, 14 Dec 2006 15:08:16 -0800
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: ohci 1394 on Window XP failed to read from my driver
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Hi,

    i developed a 1394a driver for our product, a disk module.
    When i connected our module to ohci 1394a on Window XP,
    Window complained that it fails to read the following addresses
    from my 1394:

    0xFFFFF0F00614
    0xFFFFF0F005xx
    0xFFFFF0F00100

    Is this a legal access? Should my driver support it? I can't find
    any book/papers describes the content in the above address range.
    Please help.

    Thanks.


    Li-Juen




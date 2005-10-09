Message-ID: <4349AD44.3050008@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 security issue
References: <200510091221.16785.dan@dennedy.org>
In-Reply-To: <200510091221.16785.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  9 16:54:10 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>, Andy Wingo <wingo@pobox.com>

A side note: The fact that /dev/raw1394 was apparently owned by 'disk' 
group on Ubuntu might have had the simple reason that some script 
applied the same ownership as for /dev/raw{1...255} which are indeed 
(rarely used, special-purpose) disk devices. Anyway, it is of course an 
inappropriate group for /dev/raw1394.

Ownership by a "video" or "usb" group seems to be acceptable on 
desktops. Servers (file servers, shell servers etc.) should leave it to 
root:root if FireWire support was enabled at all.
-- 
Stefan Richter
-=====-=-=-= =-=- -=-=-
http://arcgraph.de/sr/




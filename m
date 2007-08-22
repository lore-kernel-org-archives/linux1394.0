Message-ID: <46CC56E9.6000406@poncenby.plus.com>
Date: Wed, 22 Aug 2007 16:31:53 +0100
From: poncenby <smythe@poncenby.plus.com>
MIME-Version: 1.0
Subject: first post...
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

List,

I have some code which uses raw1394_get_config_rom to dump the 1024 byte 
CSR to a file.
I have some more code which uses raw1394_update_config_rom to read a 
file from disk and update the CSR of a given node.
When I set the CSR it seems to work fine, however two lines appear in 
dmesg after it is executed which make me think all is not well:

[ 4264.792000] ieee1394: hpsb_update_config_rom() is deprecated
[ 4264.792000] ieee1394: Failed to generate Configuration ROM image for 
host 0

Is anyone able to shed any light on this output and if this means the 
CSR is not actually getting updated?

pertinent details:
2.6.20-16
libraw 1.2.0
anything else needed?

Many thanks

mgb




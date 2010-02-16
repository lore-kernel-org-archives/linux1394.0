Date: Tue, 16 Feb 2010 23:59:17 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Configuration ROM pretty printer
Message-ID: <tkrat.fecbbb965d6de2c8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

Hi lists,

I wrote a little utility which reads a config ROM from stdin and writes
an annotated human-readable representation of it to stdout.

The following types of data can be fed into it:
  - A binary config ROM image in the original byte order,
  - a config ROM image as found in Linux' firewire-core sysfs interface,
    e.g. /sys/bus/firewire/devices/fw0/config_rom (which is an array of
    u_int32_t in CPU byte order),
  - or a debug log obtained by means of firewire-ohci's debug facility.

Here is an example of it in action:
Input:   https://bugzilla.redhat.com/attachment.cgi?id=336233
Output:  https://bugzilla.redhat.com/attachment.cgi?id=394655

I think I implemented all of the directory types and leaf types that are
defined in IEEE 1212.  Not yet implemented is interpretation of
well-known immediate values as defined in IEEE 1394, SBP-2, IIDC, or
other unit architecture specs (only the key ID is annotated, not their
particular values).

The program (a python script) can be downloaded from
http://user.in-berlin.de/~s5r6/linux1394/ls1394/crpp_v20100216 .
-- 
Stefan Richter
-=====-==-=- --=- =----
http://arcgraph.de/sr/





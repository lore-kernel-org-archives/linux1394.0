Subject: question about header size table in ohci1394.c
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1037224573.2799.1539.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 13 13:58:01 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I'm wondering why the entry for TCODE_ISO_DATA is 2 in the array
hdr_sizes[] when the header size for ISO packets is only 1 quadlet. 
This code gets compiled out for little endian machines but does affect
big endian machines.  From what I can tell from the code, it looks as
though not only is the ISO header byte swapped (which is needed for
big-endian machines) but so is the first quadlet of the data on
big-endian machines.  Is this a bug, or could someone explain why the
first 2 quadlets of ISO data is byte swapped on big endian machines?

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com





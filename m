Message-Id: <200210200142.g9K1g3Eu001889@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: rev 617 broken for kernel 2.4.19 + libraw access (2)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 18:43:03 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 20 Oct, I wrote:
> I just compiled rev 617 drivers within a vanilla 2.4.19 kernel
> [...] The modules load fine as usual, but testlibraw and gscanbus
> come to a halt early. [...]

I forgot: The last revision I used before was 579, which was fine
for me. I changed nothing except for the content of drivers/ieee1394.
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/





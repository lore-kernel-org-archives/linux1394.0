From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: RE: Firewire Network Adaptors
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3EEF4175.30745.1387944@localhost>
In-reply-to: <NDBBLGIKBJENLAMOLFHGMEEECIAB.mknecht@controlnet.com>
References: <3EEECBD9.3170.170B61@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 07:28:07 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>, linux1394-devel@lists.sourceforge.net

On 17 Jun 2003 at 6:57, Mark Knecht wrote:

> Hi Michael,
>    What is the document name and number of your stable 1394 wireless spec?
> 

Hi Mark,

I was talking about the official ETSI BRAN Hiperlan/2 standards. The official 
documents are:
 
*   ETSI TS 101 493-3 V1.2.1 "HIPERLAN Type 2;Packet based Convergence Layer; Part 
    3: IEEE 1394 Service Specific Convergence Sublayer (SSCS)" 
*   ETSI TS 101 493-4 V1.1.1 "HIPERLAN Type 2;Packet based Convergence Layer;Part 
    4: IEEE 1394 Bridge Specific Functions sub-layer for restricted topology"

They are available free of charge from the ETSI web page (www.etsi.org)

>    Assuming the spec didn't change much, the Philips/Thomson spec allowed
> only a single 1394 wireless bridge on the bus, and would actually
> automatically disable if a second hard wired bridge was discovered. Did your
> spec do anything similar, or did it allow multiple wireless bridges. Those
> of us not driving the spec were potentially interested in more bridges.
> 
>    FYI for others possibly reading this. The presumed use of the
> Philip/Thomson spec was to bridge to a single HDTV located in a second room
> in the same house. I.e. - A set top box at the access point in the house
> going to a bridge, and then a wireless connection to the HDTV located
> elsewhere in the house.
> 
I'm not an expert on wireless 1394. The Thomson demonstration is definitely 
based on Hiperlan/2, but someone else told me that they have a demo room with 
several 1394 devices connected wireless. On the other hand, I remember a 
presentation by Philips where a wireless connection just acts as a bridge 
between two wired 1394 clusters. 

Regards,
Michael Scholles
-- 
+---+---+-+-+-+-+ +---------------------------------------+
|   |   |_|_|_|_| | Michael Scholles / Fraunhofer IPMS    |
|___|___|_|_|_|_| | Division Director "Electronic Systems"|
|   |   |_|_|_|_| | Grenzstrasse 28; 01109 Dresden/Germany|
|___|___|_|_|_|_| | Phone: +49-(0)351-8823-201            |
|  __        __ | | Fax:   +49-(0)351-8823-266            |
| /_   /_   /_  | | michael.scholles@ipms.fraunhofer.de   |
|/    / /  /_/  | | http://www.ipms.fraunhofer.de         |
+-------+-------+ +---------------------------------------+





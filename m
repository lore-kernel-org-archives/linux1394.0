From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: Root node
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3F32785A.17160.1D07978@localhost>
In-reply-to: <20030807134825.GB17715@localhost>
References: <1060263068.8361.11.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 07:02:04 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On 7 Aug 2003 at 15:48, Arne Caspari wrote:
 
> You do not do anything to become root but a reset in your code. Does this change
> anything? If I issue a reset with gscanbus, nothing happens to the topology.
> 

There is something called a PHY configuration packet that has a force_root 
entry. If force_root set to one and the PHY config packet send to a specific 
node, this node will become root after the next bus reset.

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





Message-ID: <461D4D9B.3020704@s5r6.in-berlin.de>
Date: Wed, 11 Apr 2007 23:05:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/5] Only free ORBs that completed the initial transaction.
References: <1176243080579-git-send-email-krh@redhat.com>
	<11762430853030-git-send-email-krh@redhat.com>
	<11762430863671-git-send-email-krh@redhat.com>
	<11762430863077-git-send-email-krh@redhat.com>
	<1176243087339-git-send-email-krh@redhat.com>
In-Reply-To: <1176243087339-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> In some situations we can receive the ORB status write before we
> have received the ORB pointer write response.  When this happens,
> we assume that the fw_transaction is finished and free the ORB
> struct containing the fw_transaction.
> 
> This fix make the status write logic only accept status writes
> for ORBs where the initial ORB pointer write transaction finished.

Do you mean a target could send status before the ORB pointer write
response?  Or do you mean that the driver could get them in a different
order than they went in in hardware?
-- 
Stefan Richter
-=====-=-=== -=-- -=-==
http://arcgraph.de/sr/




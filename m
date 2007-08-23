Message-ID: <46CE11E3.9010809@poncenby.plus.com>
Date: Fri, 24 Aug 2007 00:01:55 +0100
From: poncenby <smythe@poncenby.plus.com>
MIME-Version: 1.0
Subject: raw1394_read questions
References: <46CC56E9.6000406@poncenby.plus.com>
In-Reply-To: <46CC56E9.6000406@poncenby.plus.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

List,

I'm using raw1394_read and can successfully read memory but only up to 
2116 bytes, after this, even using 2117 bytes, an error code of -1102 
(timeout) returns. and now once this timeout has occurred once I can no 
longer perform any reads, I need to disconnect and reconnect the cable 
to successfully perform reads of up to 2116 bytes.

would anyone have any ideas why this might be and how to avoid timeouts?

also, is this the right list to post to with questions like this?

many thanks

mgb





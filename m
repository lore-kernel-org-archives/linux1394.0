Message-ID: <548B61C7.2050900@gmail.com>
Date: Fri, 12 Dec 2014 16:44:39 -0500
From: nick <xerofoify@gmail.com>
MIME-Version: 1.0
Subject: FIXME in net.c
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Greetings Stefan,
Is the below code OK for all cases or do we have cases where this is incorrect and therefore the function needs to be re factored. I am assuming there aren't as the maintainer please let me known if I am wrong.
Thanks for Your Time,
Nick 
 /* FIXME: is this correct for all cases? */
 static bool fwnet_frag_overlap(struct fwnet_partial_datagram *pd,
                               unsigned offset, unsigned len)
{
        struct fwnet_fragment_info *fi;
        unsigned end = offset + len;
 
        list_for_each_entry(fi, &pd->fi_list, fi_link)
                if (offset < fi->offset + fi->len && end > fi->offset)
                        return true;

         return false;
}




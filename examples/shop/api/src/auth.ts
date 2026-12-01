import type { NextFunction, Request, Response } from 'express';
import { verify } from './token';

export function requireUser(request: Request, response: Response, next: NextFunction) {
    const token = request.headers.authorization?.replace('Bearer ', '');
    if (!token || !verify(token)) {
        response.status(401).end();
        return;
    }
    next();
}
